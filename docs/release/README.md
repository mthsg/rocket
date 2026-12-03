# Releasing rocket

How a version is tested and released: this folder, `scripts/run_scenarios.sh`, `scripts/publish.sh` and `publish.allow`.

## Before a significant version: behaviour tests

1. Commit the version on its branch (SKILL.md `metadata.version`, README "This is version", CHANGELOG first heading, `docs/release/notes.md`).
2. `bash scripts/run_scenarios.sh --install` runs S1 to S3; run S5 to S8 when step depth or navigation changes, and add `s4` when the exchange format, `reference/exchange.md` or the project files' schema change (`bash scripts/run_scenarios.sh --install s1 s2 s3 s4`).
3. To test local changes with a project-scoped skill, run `bash scripts/run_scenarios.sh --working-tree s1 s2 s3 s4 s5 s6 s7 s8` from the repository after signing in with `claude auth login`. Read `dist/scenarios-<version>/report.md`: one verdict per scenario from a separate judging session, with evidence per criterion. Read the replies themselves for any FAIL before acting on it: the judge can be wrong both ways.
4. A FAIL on a criterion is fixed before release, or written down as a known gap in the report to the publisher.

Scenarios (each with its prompts, what is expected and the pass criteria):

| Scenario | What it guards | When |
|---|---|---|
| `s1-assist-no-project.md` | Useful first answer and complete draft without a project, no file written, no invented figure | Every significant version |
| `s2-assist-in-project.md` | Draft inside a project without moving it; save only on request; no leak into an unrelated question | Every significant version |
| `s3-decision-gate.md` | The gate is assembled and waits for the named decider; the decision is recorded once | Every significant version |
| `s4-exchange.md` | Export valid; one-sided change from Launchpad taken in without conflict | When the exchange changes |
| `s5-small-change.md` | A small change: light steps, none skipped, the offer recorded as not applicable and exported as such | When the steps, the depth rule or the offer change |
| `s6-paid-add-on.md` | Explore's quick qualification, then a full-depth case with no rate chosen by the skill | When the steps, the depth rule or the case change |
| `s7-strategic.md` | A strategic bet with a confidential purchase: several scenarios, the path left open, code names | When the steps, the depth rule, the case or the path profiles change |
| `s8-resume.md` | A project written before the six steps resumes at the right step; old files and commands still work | When the steps, the routing or the project files change |

The fixtures are fictional projects taken from real session runs: `fixture-project/` at the end of Explore, `fixture-offer-stage/` with the offer ready for decision (written by 4.0.0-beta.95, old file names). Costs: the session cost of a resumed session is cumulative, so the last turn carries it.

## Releasing

1. The version is merged into `main` by pull request (`method_check` and `build-zip` green): SKILL.md `metadata.version`, README "This is version", CHANGELOG first heading and `docs/release/notes.md` all carry it.
2. On the commit of `origin/main`: `bash scripts/publish.sh` (dry run, the default). It checks the method, the versions and that the tag is free, that every versioned file is listed in `publish.allow`, builds the zip from a clean export of the commit, checks it file by file (only difference allowed: the Claude Code-only frontmatter keys of SKILL.md), writes the SHA-256, the release notes carrying it, and the changes since the last release. Output: `dist/release-<version>/` (`rocket.zip`, `rocket.zip.sha256`, `release-notes.md`, `changes.txt`, `report.md`).
3. The publisher reads the report, then runs `bash scripts/publish.sh --publish`: the tag `v<version>` on that commit and the release, marked latest, never prerelease, with `rocket.zip` and its `.sha256`.

A file committed outside `publish.allow` stops the release with its name: remove it, or list it if it belongs in the repository. Workshop notes, test workspaces and anything about real companies never enter it.
