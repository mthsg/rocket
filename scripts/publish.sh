#!/usr/bin/env bash
# Release of rocket from a commit of main.
#
#   bash scripts/publish.sh               dry run (default): every check and the output folder, nothing created
#   bash scripts/publish.sh --publish     the same, then the tag v<version> on that commit and the release, marked latest
#   options: --out <dir> (default dist/release-<version>)
#
# Steps: the commit is the one of origin/main; method check; version coherence (SKILL.md, README, CHANGELOG,
# release notes, tag free); every versioned file listed in publish.allow; build-zip run on a clean export of
# the commit; the zip checked file by file against it (only difference allowed: the Claude Code-only keys of
# the SKILL.md frontmatter); SHA-256; release notes carrying it; changes since the latest release.
# Output: <out>/rocket.zip, rocket.zip.sha256, release-notes.md, changes.txt, report.md.
set -euo pipefail

REPO="mthsg/rocket"

mode="dry-run"; out=""
while [ $# -gt 0 ]; do
  case "$1" in
    --dry-run) mode="dry-run" ;;
    --publish) mode="publish" ;;
    --out) out="$2"; shift ;;
    -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

report_lines=()
ok()   { echo "ok    $*"; report_lines+=("- ok: $*"); }
warn() { echo "warn  $*"; report_lines+=("- warning: $*"); }
fail() { echo "FAIL  $*" >&2; report_lines+=("- FAILED: $*"); write_report; exit 1; }
write_report() {
  [ -n "${out:-}" ] && [ -d "$out" ] || return 0
  {
    echo "# Release report: rocket ${version:-?} ($mode)"
    echo
    echo "Commit: $(git rev-parse HEAD) ($(git rev-parse --abbrev-ref HEAD))"
    echo "Date: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
    echo
    printf '%s\n' "${report_lines[@]}"
  } > "$out/report.md"
}

# 0. The commit: a release is made from the commit of origin/main, never from the working tree.
git fetch -q origin main 2>/dev/null || { [ "$mode" = "publish" ] && { echo "FAIL  cannot fetch origin" >&2; exit 1; }; }
if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
  [ "$mode" = "publish" ] && { echo "FAIL  HEAD is not origin/main: check out main and pull first" >&2; exit 1; }
  echo "warn  HEAD is not origin/main: dry run only"
fi
if ! git diff --quiet HEAD -- || ! git diff --cached --quiet; then
  [ "$mode" = "publish" ] && { echo "FAIL  uncommitted changes to versioned files" >&2; exit 1; }
  echo "warn  uncommitted changes are ignored: the release reads HEAD"
fi

# 1. Method.
python3 scripts/method_check.py >/dev/null || { echo "FAIL  method check" >&2; exit 1; }

# 2. Versions.
version="$(git show HEAD:SKILL.md | awk '/^---/{n++; next} n==1 && /^[[:space:]]+version:/{print $2; exit}')"
[ -n "$version" ] || { echo "FAIL  no metadata.version in SKILL.md" >&2; exit 1; }
tag="v$version"
out="${out:-$root/dist/release-$version}"
rm -rf "$out"; mkdir -p "$out"
ok "method copies match method.lock.json"

[ "$(git show HEAD:CHANGELOG.md | grep -m1 '^## ' | sed 's/^## //')" = "$version" ] || fail "CHANGELOG first entry is not $version"
git show HEAD:README.md | grep -q "This is version $version\." || fail "README does not say 'This is version $version.'"
notes_src="docs/release/notes.md"
git show "HEAD:$notes_src" > "$work/notes.md" 2>/dev/null || fail "missing $notes_src"
[ "$(grep -m1 '^## ' "$work/notes.md" | sed 's/^## //')" = "$version" ] || fail "$notes_src is not for $version"
if remote_tags="$(git ls-remote --tags origin 2>/dev/null)"; then
  if grep -q "refs/tags/$tag\$" <<<"$remote_tags"; then fail "tag $tag already exists"; fi
  ok "version $version: SKILL.md, README, CHANGELOG and release notes agree; tag $tag is free"
else
  [ "$mode" = "publish" ] && fail "cannot reach origin to check tag $tag"
  warn "version $version agrees across files; tag not checked (origin unreachable)"
fi

# 3. Every versioned file is listed.
allow=()
while IFS= read -r line || [ -n "$line" ]; do
  line="${line%%#*}"; line="$(echo "$line" | xargs)"
  [ -n "$line" ] && allow+=("$line")
done < <(git show HEAD:publish.allow)
unlisted=(); count=0
while IFS= read -r f; do
  count=$((count+1)); a=0
  for p in "${allow[@]}"; do [[ "$f" == $p ]] && { a=1; break; }; done
  [ $a = 1 ] || unlisted+=("$f")
done < <(git ls-tree -r --name-only HEAD)
[ ${#unlisted[@]} -eq 0 ] || fail "versioned but not in publish.allow (remove it, or list it if it belongs here): ${unlisted[*]}"
ok "publish.allow: all $count versioned files listed"

# 4. Zip, built by the repository's build script on a clean export of the commit.
mkdir -p "$work/tree"
git archive HEAD | tar -x -C "$work/tree"
SOURCE_DATE_EPOCH="$(git log -1 --format=%ct HEAD)" bash "$work/tree/scripts/build-zip.sh" >/dev/null || fail "build-zip on the commit"
mv "$work/tree/dist/rocket.zip" "$out/rocket.zip"
ok "rocket.zip built from $(git rev-parse --short HEAD), dated by the commit (deterministic)"

# 5. Zip content against the commit.
python3 -I - "$out/rocket.zip" "$work/tree" <<'PY' || fail "zip content differs from the commit (see above)"
import sys, zipfile, pathlib, re
zpath, tree = sys.argv[1], pathlib.Path(sys.argv[2])
z = zipfile.ZipFile(zpath)
names = {n for n in z.namelist() if not n.endswith("/")}
expected = {"rocket/" + p for p in ("SKILL.md", "README.md", "LICENSE", "NOTICE")}
for d in ("reference", "templates"):
    expected |= {"rocket/" + str(p.relative_to(tree)) for p in (tree / d).rglob("*") if p.is_file() and p.name != ".DS_Store"}
errors = [f"in zip, not in the commit: {n}" for n in sorted(names - expected)]
errors += [f"in the commit, not in zip: {n}" for n in sorted(expected - names)]
for n in sorted(names & expected):
    data, src = z.read(n), (tree / n[len("rocket/"):]).read_bytes()
    if n == "rocket/SKILL.md":
        def split(b):
            t = b.decode("utf-8"); m = re.match(r"---\n(.*?\n)---\n", t, re.S)
            return (m.group(1), t[m.end():]) if m else (None, t)
        zf, zb = split(data); sf, sb = split(src)
        kept = "".join(l for l in sf.splitlines(True) if not re.match(r"(argument-hint|user-invocable):", l)) if sf else None
        if zb != sb: errors.append("SKILL.md body differs")
        if zf != kept: errors.append("SKILL.md frontmatter differs beyond the Claude Code-only keys")
    elif data != src:
        errors.append(f"differs: {n}")
for e in errors: print("  " + e, file=sys.stderr)
sys.exit(1 if errors else 0)
PY
ok "zip matches the commit file by file ($(unzip -Z1 "$out/rocket.zip" | grep -vc '/$') files; SKILL.md differs only by the Claude Code-only frontmatter keys)"

# 6. SHA-256.
(cd "$out" && shasum -a 256 rocket.zip > rocket.zip.sha256)
sha="$(cut -d' ' -f1 "$out/rocket.zip.sha256")"
ok "SHA-256 $sha"

# 7. Release notes: docs/release/notes.md (heading = version; first paragraph = summary) + the fingerprint.
summary="$(awk 'NR>1 && NF {print; exit}' "$work/notes.md")"
{
  awk -v s="$summary" 'body && (NF || started) {started=1; print; next} $0==s {body=1}' "$work/notes.md"
  echo
  echo "SHA-256 of \`rocket.zip\`: \`$sha\`"
} > "$out/release-notes.md"
ok "release notes written with the fingerprint"

# 8. Changes since the latest release.
last="$(git describe --tags --abbrev=0 HEAD 2>/dev/null || true)"
if [ -n "$last" ]; then
  git diff --stat "$last" HEAD > "$out/changes.txt"
  ok "changes since $last: $(tail -1 "$out/changes.txt" | xargs) (changes.txt)"
else
  warn "no earlier release tag found locally (git fetch --tags): no change list"
fi

if [ "$mode" = "dry-run" ]; then
  ok "dry run: no tag, no release"
  write_report
  echo "Output: $out"
  exit 0
fi

# 9. Release (only with --publish): the tag on this commit, the release marked latest, never prerelease.
gh release create "$tag" "$out/rocket.zip" "$out/rocket.zip.sha256" --repo "$REPO" --target "$(git rev-parse HEAD)" \
  --title "rocket $version" --notes-file "$out/release-notes.md" --latest
ok "release $tag created on $(git rev-parse --short HEAD), marked latest"
write_report
echo "Output: $out"
