#!/usr/bin/env bash
# Build dist/rocket.zip for Claude.ai and the Claude app (Settings > Capabilities > Skills > Upload).
# The zip contains a rocket/ folder at its root. Claude Code-only frontmatter keys
# (argument-hint, user-invocable) are removed from SKILL.md in the zip, because the
# Claude.ai uploader only accepts name, description, license, allowed-tools,
# metadata and compatibility.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
dist="$repo_root/dist"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

# The method lives in its method, kept by the author and copied here: refuse to build on a copy that drifted from it.
python3 "$repo_root/scripts/method_check.py"

mkdir -p "$stage/rocket" "$dist"
cp "$repo_root/SKILL.md" "$repo_root/README.md" "$repo_root/LICENSE" "$repo_root/NOTICE" "$stage/rocket/"
cp -R "$repo_root/reference" "$repo_root/templates" "$stage/rocket/"

# Strip Claude Code-only keys from the frontmatter (first block between --- lines).
awk '
  BEGIN { fm = 0 }
  /^---[[:space:]]*$/ { fm++; print; next }
  fm == 1 && /^(argument-hint|user-invocable):/ { next }
  { print }
' "$repo_root/SKILL.md" > "$stage/rocket/SKILL.md"

# Deterministic archive: the same commit gives the same bytes, so a dry run and a release share one SHA-256.
# Entries sorted, one fixed date (SOURCE_DATE_EPOCH, else the last commit's date, else 2026-01-01 UTC), fixed modes.
epoch="${SOURCE_DATE_EPOCH:-$(git -C "$repo_root" log -1 --format=%ct 2>/dev/null || echo 1767225600)}"
rm -f "$dist/rocket.zip"
python3 -I - "$stage" "$dist/rocket.zip" "$epoch" <<'PY'
import sys, time, zipfile, pathlib
stage, dest, epoch = pathlib.Path(sys.argv[1]), sys.argv[2], int(sys.argv[3])
when = time.gmtime(max(epoch, 315532800))[:6]  # zip dates start in 1980
paths = sorted(p for p in (stage / "rocket").rglob("*") if p.name != ".DS_Store")
with zipfile.ZipFile(dest, "w") as z:
    for p in [stage / "rocket"] + paths:
        name = str(p.relative_to(stage)) + ("/" if p.is_dir() else "")
        info = zipfile.ZipInfo(name, when)
        info.create_system = 3
        if p.is_dir():
            info.external_attr = (0o40755 << 16) | 0x10
            z.writestr(info, b"")
        else:
            info.external_attr = 0o100644 << 16
            info.compress_type = zipfile.ZIP_DEFLATED
            z.writestr(info, p.read_bytes(), compresslevel=9)
PY

echo "Built $dist/rocket.zip"
unzip -l "$dist/rocket.zip" | tail -n 1
