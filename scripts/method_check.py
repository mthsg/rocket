#!/usr/bin/env python3
"""Lock test of the method copies in this skill (standard library only, no network).

    python3 scripts/method_check.py          check: copies against method.lock.json, SKILL.md against the copies
    python3 scripts/method_check.py write    rewrite every generated block (SKILL.md tables, journey.md tables, the
                                            roles of each stage file) from the copies

The method's own repository, kept by the author, is the only place the method changes. This skill keeps copies of the files it
consumes, listed with their sha256 in method.lock.json. The check fails when a copy differs from the lock, when the
generated block of SKILL.md differs from what the copies render, or when a hand-written table of SKILL.md names a
stage, an outcome or a command the copies do not have. When the method is checked out next to this repository, its
own `verify` can be run too:

    python3 <method>/scripts/method.py verify . \\
        method/journey-matrix.json=reference/journey-matrix.json method/disciplines.json=reference/disciplines.json \\
        exchange/rocket-project.schema.json=reference/rocket-project.schema.json \\
        exchange/exchange-keys.json=reference/exchange-keys.json \\
        exchange/exchange-migration.json=reference/exchange-migration.json \\
        exchange/rocket-format4.schema.json=reference/rocket-format4.schema.json \\
        exchange/format4-rules.json=reference/format4-rules.json
"""
import hashlib
import json
import pathlib
import re
import sys

# The method's former name: read in an older lock, never written.
OLD_NAME = "can" + "on"
ROOT = pathlib.Path(__file__).resolve().parent.parent
LOCK = ROOT / "method.lock.json"
SKILL = ROOT / "SKILL.md"
COPIES = {
    "method/journey-matrix.json": "reference/journey-matrix.json",
    "method/disciplines.json": "reference/disciplines.json",
    "method/convictions.json": "reference/convictions.json",
    "method/scales.json": "reference/scales.json",
    "method/legacy-map.json": "reference/legacy-map.json",
    "exchange/rocket-project.schema.json": "reference/rocket-project.schema.json",
    "exchange/exchange-keys.json": "reference/exchange-keys.json",
    "exchange/exchange-migration.json": "reference/exchange-migration.json",
    "exchange/rocket-format4.schema.json": "reference/rocket-format4.schema.json",
    "exchange/format4-rules.json": "reference/format4-rules.json",
    "method/steps.json": "reference/steps.json",
}
# The command that runs each visible step (the skill's choice; the method names the steps, not the commands).
STEP_COMMANDS = {"explore": "explore", "case": "case", "path": "path", "offer": "offer", "prepare": "prepare",
                 "launch_learn": "learn"}
def block(name):
    return re.compile(rf"(<!-- @generated {name} -->\n)(.*?)(<!-- @end {name} -->)", re.S)


BLOCK = block("map")


def load(rel):
    return json.loads((ROOT / rel).read_text(encoding="utf-8"))


def plain(text):
    # SKILL.md is written with straight apostrophes; the method keeps typographic ones.
    return text.replace("’", "'")


def render_map():
    d = load(COPIES["method/disciplines.json"])
    pillars = {p["key"]: p for p in d["pillars"]}
    rows = ["| Pillar | Promise | # | Discipline | Key line | Starting tool | Command |",
            "|---|---|---|---|---|---|---|"]
    seen = set()
    for x in sorted(d["disciplines"], key=lambda x: x["number"]):
        p = pillars[x["pillar"]]
        first = x["pillar"] not in seen
        seen.add(x["pillar"])
        commands = ", ".join(f"`{c}`" for c in x["commands"]) or "No command"
        cells = [f"**{p['name']}**" if first else "", plain(p["promise"]) if first else "",
                 f"{x['number']:02d}", plain(x["title"]), plain(x["key_line"]),
                 ", ".join(plain(t) for t in x["starting_tools"]), commands]
        rows.append("|" + "|".join(f" {c} " if c else " " for c in cells) + "|")
    return "\n".join(rows) + "\n"


def low(text):
    return text[:1].lower() + text[1:] if text[:2] != text[:2].upper() else text


def render_roles(stage):
    rows = stage["disciplines"]
    def listed(role, with_brings=True):
        out = []
        for r in rows:
            if r["role"] != role:
                continue
            b = plain(r["brings"]["en"] or "")
            if with_brings and b:
                out.append(f"`{r['command']}` ({low(b)})")
            elif b.startswith("Allowed"):
                out.append(f"`{r['command']}` ({low(b)})")
            else:
                out.append(f"`{r['command']}`")
        return out
    lines = []
    lead = listed("leads")
    if lead:
        lines.append("- **Lead**: " + ", ".join(lead) + ".")
    contrib = listed("contributes")
    note = (stage.get("contributors_note") or {}).get("en")
    if contrib:
        head = low(plain(note)).replace("competence", "discipline").rstrip(".") + ": " if note else ""
        lines.append("- **Contribute**: " + head + ", ".join(contrib) + ".")
    wait = listed("not yet", with_brings=False)
    if wait:
        lines.append("- **Not yet**: " + ", ".join(wait) + ".")
    gov = (stage.get("governance") or {}).get("en")
    if gov:
        lines.append("- **Governance**: " + low(plain(gov)).rstrip(".") + "; written in the decision roles of `PROJECT.md`.")
    return "\n".join(lines) + "\n"


def render_matrix():
    m = load(COPIES["method/journey-matrix.json"])
    d = load(COPIES["method/disciplines.json"])
    stages = m["stages"]
    rows = ["| Discipline | " + " | ".join(f"{s['number']} {s['key'].capitalize()}" for s in stages) + " |",
            "|---|" + "---|" * len(stages)]
    for x in sorted(d["disciplines"], key=lambda x: x["number"]):
        for c in x["commands"]:
            cells = []
            for s in stages:
                rs = {r["role"] for r in s["disciplines"] if r["command"] == c}
                cells.append("**L**" if "leads" in rs else "c" if "contributes" in rs else "·")
            rows.append(f"| {x['number']:02d} `{c}` | " + " | ".join(cells) + " |")
    return "\n".join(rows) + "\n"


def ends_on(s):
    e = s["ends_on"]
    kind = e.get("kind")
    outs = ", ".join(e.get("outcomes") or [])
    if kind == "gate":
        name = {"business_case": "Business case", "path": "Path", "offer": "Offer", "go_no_go": "Go / no-go",
                "review": "Review"}[e["gate"]]
        return f"**{name} gate**" + (f": {outs}" if outs else "")
    if kind == "verdict":
        return f"Verdict: {outs}"
    if kind == "checkpoint":
        return f"A checkpoint: {outs}"
    return f"First reading: {outs}; no gate"


def render_glance():
    m = load(COPIES["method/journey-matrix.json"])
    rows = ["| # | Stage | The question | Ends on | Who decides | What a yes authorises | Command |",
            "|---|---|---|---|---|---|---|"]
    for s in m["stages"]:
        rows.append(f"| {s['number']} | {s['name']['en']} | {plain(s['question']['en'])} | {ends_on(s)} | "
                    f"{plain(s['who_decides']['en'])} | {plain(s['a_yes_authorises']['en'])} | `{s['command']}` |")
    return "\n".join(rows) + "\n"


def render_stages():
    m = load(COPIES["method/journey-matrix.json"])
    rows = ["| # | Stage | The question | Ends on | Command |", "|---|---|---|---|---|"]
    for s in m["stages"]:
        rows.append(f"| {s['number']} | {s['name']['en']} | {plain(s['question']['en'])} | {ends_on(s)} | `{s['command']}` |")
    return "\n".join(rows) + "\n"


def render_steps():
    st = load(COPIES["method/steps.json"])
    rows = ["| Step | The question | What it ends on | Inside it (stages) | Command |", "|---|---|---|---|---|"]
    for s in st["steps"]:
        stages = ", ".join(str(n) for n in s["stages"])
        rows.append(f"| {s['number']} {s['name']['en']} | {plain(s['question']['en'])} | {plain(s['result']['en'])} | "
                    f"{stages} | `{STEP_COMMANDS[s['key']]}` |")
    return "\n".join(rows) + "\n"


GENERATED = {
    "SKILL.md": [("map", render_map), ("steps", render_steps), ("stages", render_stages)],
    "reference/journey.md": [("glance", render_glance), ("matrix", render_matrix)],
}


def generated_targets():
    m = load(COPIES["method/journey-matrix.json"])
    out = {f: list(v) for f, v in GENERATED.items()}
    for s in m["stages"]:
        out.setdefault(f"reference/{s['command']}.md", []).append(("roles", lambda s=s: render_roles(s)))
    return out


def check_generated():
    errors = []
    for rel, blocks in generated_targets().items():
        text = (ROOT / rel).read_text(encoding="utf-8")
        for name, fn in blocks:
            m = block(name).search(text)
            if not m:
                errors.append(f"{rel}: generated block <!-- @generated {name} --> missing")
            elif m.group(2) != fn():
                errors.append(f"{rel}: block '{name}' differs from the method copies (run: scripts/method_check.py write)")
    return errors


def write_generated():
    for rel, blocks in generated_targets().items():
        f = ROOT / rel
        text = f.read_text(encoding="utf-8")
        for name, fn in blocks:
            if not block(name).search(text):
                print(f"{rel}: generated block <!-- @generated {name} --> missing")
                return 1
            text = block(name).sub(lambda mo, fn=fn: mo.group(1) + fn() + mo.group(3), text)
        f.write_text(text, encoding="utf-8")
    print("generated blocks written from the method copies")
    return 0


def check_lock():
    errors = []
    lock = json.loads(LOCK.read_text(encoding="utf-8"))
    listed = {e["file"]: e["sha256"] for e in lock["files"]}
    if set(listed) != set(COPIES):
        errors.append(f"method.lock.json lists {sorted(listed)}, the skill consumes {sorted(COPIES)}")
    for method_path, copy in COPIES.items():
        f = ROOT / copy
        if not f.exists():
            errors.append(f"copy missing: {copy}")
        elif method_path in listed and hashlib.sha256(f.read_bytes()).hexdigest() != listed[method_path]:
            errors.append(f"copy differs from the lock: {copy} (the method changes only in the method)")
    return errors, lock.get("method_version", lock.get(OLD_NAME + "_version"))


def check_skill():
    """The hand-written commands table of SKILL.md: every discipline command of the method, each under its number."""
    errors = []
    text = SKILL.read_text(encoding="utf-8")
    discs = load(COPIES["method/disciplines.json"])["disciplines"]
    seen = set()
    for line in text.splitlines():
        cmd = re.match(r"\| `(\w+)(?: \[[^\]]*\])?` \| Discipline (\d\d) \|", line)
        if cmd:
            seen.add(cmd.group(1))
            d = next((x for x in discs if x["number"] == int(cmd.group(2))), None)
            if not d or cmd.group(1) not in d["commands"]:
                errors.append(f"SKILL.md: `{cmd.group(1)}` listed as discipline {cmd.group(2)}, method "
                              f"{d['commands'] if d else 'none'}")
    wanted = {c for x in discs for c in x["commands"]}
    if seen != wanted:
        errors.append(f"SKILL.md: discipline commands {sorted(seen)}, method {sorted(wanted)}")
    errors += check_outcome_lists(load(COPIES["method/journey-matrix.json"]))
    conv = load(COPIES["method/convictions.json"])
    titles = re.findall(r"^\d\. \*\*(.+?)\*\*", text.split("## Five convictions", 1)[-1].split("\n## ", 1)[0], re.M)
    want = [plain(c["title"]) for c in conv["convictions"]]
    if titles != want:
        errors.append(f"SKILL.md: convictions {titles}, method {want}")
    for phrase in (conv["thesis"].rstrip("."), conv["question"].rstrip("?")):
        if phrase.lower() not in text.lower():
            errors.append(f"SKILL.md: the method's '{phrase}' is missing")
    if "cleverness of the idea" in text:
        errors.append("SKILL.md: the refrain retired in method 2.0.0 is still there")
    return errors


OUTCOME_FILES = ["SKILL.md", "README.md", "reference/journey.md", "reference/gates.md", "reference/init.md",
                 "reference/launch.md", "reference/launch-bible.md", "reference/loop.md", "reference/exchange.md"] + [
    f"reference/{s}.md" for s in ("triage", "problem", "case", "path", "offer", "readiness", "entry", "review")] + [
    "templates/gate-business-case.md", "templates/gate-offer-decision.md", "templates/gate-go-no-go.md",
    "templates/gate-growth-review.md"]
ITEM = r"\*{0,2}[A-Za-z]+\*{0,2}"
# A closed list: "a, b, c or d" (ends on or / and), or "a, b, c, d" ending a cell, a clause or the line.
LISTS = [re.compile(rf"{ITEM}(?:, {ITEM})+,? (?:or|and) {ITEM}"),
         re.compile(rf"{ITEM}(?:, {ITEM}){{2,}}(?=\s*(?:\||[.;:)]|$))")]


def check_old_name():
    """The method's former name never comes back in a file of this repository. The only exception is the legacy value
    between straight double quotes (the reference migration of an older exchange file, read and never written).
    "canonical" (a canonical JSON form) does not name the method."""
    errors = []
    word = re.compile(OLD_NAME + r"(?!ical|iq)", re.I)
    legacy = re.compile('"' + OLD_NAME + '"')
    for path in sorted(ROOT.rglob("*")):
        rel = path.relative_to(ROOT)
        if not path.is_file() or rel.parts[0] in (".git", "dist") or "__pycache__" in rel.parts:
            continue
        if word.search(str(rel)):
            errors.append(f"{rel}: the method's former name in the path")
        try:
            text = path.read_text(encoding="utf-8")
        except (UnicodeDecodeError, OSError):
            continue
        for n, line in enumerate(text.splitlines(), 1):
            if word.search(legacy.sub("", line)):
                errors.append(f"{rel}:{n}: the method's former name")
    return errors


def check_outcome_lists(matrix):
    """A closed list that holds at least three outcomes of a stage must hold only that stage's outcomes, so an
    outcome added in prose ("continue, accelerate, fix, stop or pivot") fails. Checked for the stages whose outcomes
    are single words (intake, business case, review)."""
    errors = []
    sets = []
    for st in matrix["stages"]:
        o = st["ends_on"].get("outcomes") or []
        if len(o) >= 3 and all(" " not in x for x in o):
            sets.append(set(o))
    legacy = set()
    for st in matrix["stages"]:
        legacy |= {v["key"] for v in (st["ends_on"].get("legacy_outcomes") or {}).get("values", [])}
    for rel in OUTCOME_FILES:
        f = ROOT / rel
        if not f.exists():
            continue
        for n, line in enumerate(f.read_text(encoding="utf-8").splitlines(), 1):
            for rx in LISTS:
                for m in rx.finditer(line):
                    items = [w.strip("*").lower() for w in re.split(r",? or |,? and |, ", m.group(0))]
                    if len(set(items) & legacy) >= 3 and not re.search(r"before 4\.0\.0-beta|never rewritten|legacy|recorded", line):
                        errors.append(f"{rel}:{n}: retired outcomes {items} proposed outside a note on old decisions")
                    for outcomes in sets:
                        if len(set(items) & outcomes) >= 3:
                            extra = [w for w in items if w not in outcomes]
                            if extra:
                                errors.append(f"{rel}:{n}: outcome list {items} has {extra}, method {sorted(outcomes)}")
    return sorted(set(errors))


def main(args):
    if args[:1] == ["write"]:
        return write_generated()
    errors, version = check_lock()
    errors += check_generated()
    errors += check_skill()
    errors += check_old_name()
    for e in errors:
        print("ERROR", e)
    print("method check:", "OK" if not errors else f"{len(errors)} error(s)", "· method", version)
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
