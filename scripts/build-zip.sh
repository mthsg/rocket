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

# The method lives in its canon, kept by the author and copied here: refuse to build on a copy that drifted from it.
python3 "$repo_root/scripts/canon_check.py"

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

rm -f "$dist/rocket.zip"
(cd "$stage" && zip -qr -X "$dist/rocket.zip" rocket -x '*.DS_Store')

echo "Built $dist/rocket.zip"
unzip -l "$dist/rocket.zip" | tail -n 1
