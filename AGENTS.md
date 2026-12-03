# Working on rocket: notes for coding agents

rocket is a Claude skill: a Product Marketing method that answers one question or runs an initiative from an idea to
revenue in six steps. This file tells any coding agent how the repository works. Humans start with `README.md` and
`CONTRIBUTING.md`; the rules below are the same.

## Layout
| Path | What it is |
|---|---|
| `SKILL.md` | the skill's entry point: commands, map of the twelve disciplines, the steps; some tables are generated |
| `reference/` | one file per command or topic, plus checked copies of the method (`*.json`, listed in `method.lock.json`) |
| `templates/` | the deliverables the skill writes into a project |
| `scripts/` | checks, zip build, release |
| `docs/` | evaluation notes and release scenarios |

## Commands
```sh
python3 scripts/method_check.py         # copies match method.lock.json, generated tables match the copies
python3 scripts/method_check.py write   # rewrite the generated blocks after a change to the copies
bash scripts/build-zip.sh               # build rocket.zip (SKILL.md, README, LICENSE, NOTICE, reference/, templates/)
bash scripts/publish.sh                 # release dry run; publishing is done by the maintainer only
```
There is no install step: the scripts use the Python standard library and bash.

## Rules
- Never edit the method copies in `reference/` by hand: `method_check.py` refuses the build when they drift.
  Method changes go to the maintainer first (see `CONTRIBUTING.md`).
- No figure made up, no company named as an example in the skill, no em dash, nothing that calls the network.
- Every versioned file must match a line of `publish.allow`.
- Add a line to `CHANGELOG.md` for any change a user would notice; keep the skill description under 1,024 characters.
- Work on a branch and open a pull request against `main`. Never force push.
