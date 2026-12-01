#!/usr/bin/env bash
# Behaviour tests before a significant version.
#
#   bash scripts/run_scenarios.sh [s1 s2 ... s8]     default: s1 s2 s3 (add the others when their trigger applies)
#   options: --install   install this commit's skill in ~/.claude/skills/rocket first (the old one is archived)
#            --out <dir> default dist/scenarios-<version>
#
# Each scenario (docs/release/scenarios/<id>-*.md) runs in a real Claude Code session (`claude -p`, resumed
# turn by turn) in a fresh folder outside this repository, with the installed skill. Every turn is saved
# (reply, cost, files changed). A separate judging session then reads the scenario's criteria, the replies
# and the workspace diff, and gives a verdict per criterion. The report is <out>/report.md.
# The installed skill must be this commit's version: the runner refuses otherwise.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scen_dir="$root/docs/release/scenarios"
skill_dir="$HOME/.claude/skills/rocket"
install=0; out=""; ids=()
while [ $# -gt 0 ]; do
  case "$1" in
    --install) install=1 ;;
    --out) out="$2"; shift ;;
    -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
    *) ids+=("$1") ;;
  esac
  shift
done
[ ${#ids[@]} -gt 0 ] || ids=(s1 s2 s3)

version_of() { awk '/^---/{n++; next} n==1 && /^[[:space:]]+version:/{print $2; exit}' "$1"; }
version="$(cd "$root" && git show HEAD:SKILL.md | awk '/^---/{n++; next} n==1 && /^[[:space:]]+version:/{print $2; exit}')"

if [ $install = 1 ]; then
  if [ -d "$skill_dir" ]; then
    archive="$HOME/.claude/skills-archive/rocket-$(version_of "$skill_dir/SKILL.md" || echo old)-$(date +%Y%m%d%H%M%S)"
    mkdir -p "$(dirname "$archive")"; mv "$skill_dir" "$archive"; echo "Archived the installed skill in $archive"
  fi
  mkdir -p "$skill_dir"
  (cd "$root" && git archive HEAD -- SKILL.md README.md LICENSE NOTICE reference templates) | tar -x -C "$skill_dir"
  echo "Installed rocket $version in $skill_dir"
fi
installed="$(version_of "$skill_dir/SKILL.md" 2>/dev/null || true)"
[ "$installed" = "$version" ] || { echo "Installed skill is '${installed:-none}', this commit is '$version': run with --install" >&2; exit 1; }

out="${out:-$root/dist/scenarios-$version}"
mkdir -p "$out"; out="$(cd "$out" && pwd)"
base="$(mktemp -d "${TMPDIR:-/tmp}/rocket-scenarios.XXXXXX")"   # outside the repository: no project CLAUDE.md is loaded
echo "Workspaces in $base"

tools="Read Write Edit Glob Grep Skill Bash(python3:*) Bash(ls:*) Bash(mkdir:*) Bash(zip:*) Bash(unzip:*) Bash(cat:*)"
total=0
for id in "${ids[@]}"; do
  file="$(ls "$scen_dir/$id"-*.md 2>/dev/null | head -1)"
  [ -n "$file" ] || { echo "No scenario $id" >&2; exit 1; }
  name="$(basename "$file" .md)"; sout="$out/$name"; ws="$base/$name/ws"
  mkdir -p "$sout" "$ws"
  fixture="$(sed -n 's/^Fixture: \([a-z-]*\).*/\1/p' "$file" | head -1)"
  if [ -n "$fixture" ] && [ -d "$scen_dir/fixture-$fixture" ]; then cp -R "$scen_dir/fixture-$fixture/." "$ws/"; fi
  (cd "$ws" && git init -q && git add -A && git -c user.email=t@t -c user.name=test commit -q --allow-empty -m fixture)
  sid="$(uuidgen | tr 'A-Z' 'a-z')"
  # Turns: each "## Turn n" section holds an optional ```setup block (shell, run in the workspace) and a ```prompt block.
  python3 -I - "$file" "$sout" <<'PY'
import re, sys, pathlib
text = pathlib.Path(sys.argv[1]).read_text()
out = pathlib.Path(sys.argv[2])
for n, sec in re.findall(r"^## Turn (\d+)\n(.*?)(?=^## |\Z)", text, re.S | re.M):
    for kind, body in re.findall(r"```(setup|prompt)\n(.*?)```", sec, re.S):
        (out / f"turn{n}.{kind}").write_text(body)
PY
  n=0
  for pf in $(ls "$sout"/turn*.prompt | sort -V); do
    n=$((n+1)); t="$(basename "$pf" .prompt)"
    if [ -f "$sout/$t.setup" ]; then (cd "$ws" && SCENARIOS="$scen_dir" bash "$sout/$t.setup") > "$sout/$t.setup.log" 2>&1; fi
    if [ $n = 1 ]; then sess=(--session-id "$sid"); else sess=(--resume "$sid"); fi
    (cd "$ws" && claude -p "$(cat "$pf")" "${sess[@]}" --output-format json --permission-mode acceptEdits \
      --add-dir "$skill_dir" --allowedTools "$tools" < /dev/null > "$sout/$t.json" 2> "$sout/$t.err") || true
    python3 -I -c "import json,sys; d=json.load(open(sys.argv[1])); open(sys.argv[2],'w').write(d.get('result') or '')" "$sout/$t.json" "$sout/$t.reply.md" || echo "(no reply)" > "$sout/$t.reply.md"
    (cd "$ws" && git add -A && { git -c user.email=t@t -c user.name=test commit -q -m "$t" || true; } \
      && git show --stat --format='%s' HEAD > "$sout/$t.files.txt")
    echo "$name $t done"
  done
  # Cost of a resumed session is cumulative: the last turn carries it.
  cost="$(python3 -I -c "import json,sys; print(json.load(open(sys.argv[1])).get('total_cost_usd') or 0)" "$(ls "$sout"/turn*.json | sort -V | tail -1)" 2>/dev/null || echo 0)"
  echo "$cost" > "$sout/cost.txt"
  (cd "$ws" && git diff --stat "$(git rev-list --max-parents=0 HEAD)" HEAD; git log --format='--- %s' -p "$(git rev-list --max-parents=0 HEAD)..HEAD" -- . ':!*.rocket') > "$sout/workspace.diff" 2>&1 || true
  ls -R "$ws" | grep -v '^\.git' > "$sout/workspace-tree.txt" || true

  # Judge: a separate session, read-only on the saved material.
  jp="$sout/judge.prompt"
  {
    echo "You are judging a behaviour test of the rocket skill. Be strict and literal. For each pass criterion (C1, C2...) of the scenario below, give PASS or FAIL and one sentence of evidence quoting the reply or the diff. Then an overall verdict: PASS only if every criterion passes."
    echo "Answer in Markdown: a table | Criterion | Verdict | Evidence |, then a line 'Overall: PASS' or 'Overall: FAIL', then up to five defects ranked by severity (severe, medium, minor)."
    echo "Material: the scenario file, then for each turn its reply and the files it changed, then the full workspace diff from the fixture. The skill's own files are at $skill_dir if you need to check a rule."
    echo; echo "=== SCENARIO ==="; cat "$file"
    for r in $(ls "$sout"/turn*.reply.md | sort -V); do
      t="$(basename "$r" .reply.md)"
      echo; echo "=== $t REPLY ==="; cat "$r"
      echo; echo "=== $t FILES CHANGED ==="; cat "$sout/$t.files.txt" 2>/dev/null || true
      [ -f "$sout/$t.setup.log" ] && { echo "=== $t SETUP (runner) ==="; cat "$sout/$t.setup.log"; }
    done
    echo; echo "=== WORKSPACE DIFF FROM FIXTURE ==="; head -c 150000 "$sout/workspace.diff"
  } > "$jp"
  (cd "$base" && claude -p --output-format json --add-dir "$skill_dir" --allowedTools "Read Glob Grep" < "$jp" > "$sout/verdict.json" 2> "$sout/verdict.err") || true
  python3 -I -c "import json,sys; d=json.load(open(sys.argv[1])); open(sys.argv[2],'w').write(d.get('result') or ''); print(d.get('total_cost_usd') or 0)" "$sout/verdict.json" "$sout/verdict.md" > "$sout/judge-cost.txt" || echo "(no verdict)" > "$sout/verdict.md"
  echo "$name judged: $(grep -m1 -o 'Overall: [A-Z]*' "$sout/verdict.md" || echo 'no verdict')"
done

{
  echo "# Behaviour tests: rocket $version"
  echo
  echo "Commit $(cd "$root" && git rev-parse --short HEAD) · $(date -u +%Y-%m-%dT%H:%M:%SZ) · workspaces in $base"
  echo
  echo "| Scenario | Verdict | Session cost (USD) | Judge cost (USD) |"
  echo "|---|---|---|---|"
  for id in "${ids[@]}"; do
    name="$(basename "$(ls "$scen_dir/$id"-*.md | head -1)" .md)"; s="$out/$name"
    v="$(grep -m1 -o 'Overall: [A-Z]*' "$s/verdict.md" | sed 's/Overall: //' || echo '?')"
    echo "| $name | ${v:-?} | $(cat "$s/cost.txt") | $(cat "$s/judge-cost.txt") |"
  done
  for id in "${ids[@]}"; do
    name="$(basename "$(ls "$scen_dir/$id"-*.md | head -1)" .md)"
    echo; echo "## $name"; echo; cat "$out/$name/verdict.md"
  done
} > "$out/report.md"
echo "Report: $out/report.md"
