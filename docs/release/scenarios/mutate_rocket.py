"""Answer one open question on the Launchpad side of the newest exported .rocket file (scenario S4).

usage: python3 -I mutate_rocket.py <workspace>
Writes <same name>-from-launchpad.rocket next to the export, and prints what changed.
"""
import json, random, sys, time, zipfile
from datetime import datetime, timezone
from pathlib import Path

CROCKFORD = "0123456789ABCDEFGHJKMNPQRSTVWXYZ"


def ulid():
    t = int(time.time() * 1000)
    head = "".join(CROCKFORD[(t >> (5 * i)) & 31] for i in reversed(range(10)))
    return head + "".join(random.choice(CROCKFORD) for _ in range(16))


ws = Path(sys.argv[1])
exports = sorted((p for p in ws.rglob("*.rocket") if not p.stem.endswith("-from-launchpad")), key=lambda p: p.stat().st_mtime)
if not exports:
    sys.exit("no .rocket file to mutate")
src = exports[-1]
dst = src.with_name(src.stem + "-from-launchpad.rocket")
zin = zipfile.ZipFile(src)
lines = zin.read("entries.jsonl").decode("utf-8").splitlines()
now = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.000Z")
done = None
for i, line in enumerate(lines):
    if not line.strip():
        continue
    e = json.loads(line)
    c = e.get("content") or {}
    if e.get("type") == "question" and c.get("open") and c.get("answer") is None:
        c.update(open=False, answer="Answered in Launchpad: not available before the gate; proceed without it.",
                 answered_on=now[:10], answered_by="Léa Dubois")
        e.update(content=c, parent_rev=e.get("rev"), rev=ulid(), origin="launchpad")
        lines[i] = json.dumps(e, ensure_ascii=False)
        done = e
        break
if not done:
    sys.exit("no open question in the export")
with zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
    for item in zin.infolist():
        data = "\n".join(lines).encode("utf-8") + b"\n" if item.filename == "entries.jsonl" else zin.read(item.filename)
        zout.writestr(item, data)
print(f"{dst.name}: answered question {done['id']} ({done['content'].get('question', '')[:80]})")
