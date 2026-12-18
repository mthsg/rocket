# Project files, markers, language and batch mode

Apply [lifecycle controls](lifecycle.md) first, including the final authority and evidence check. For existing products the retrospective route takes precedence over new-launch defaults.

The rules for reading and writing project files. `init` creates them; formal stage and gate commands maintain them. Ordinary Assist requests, even when project context is used, do not write files or advance state unless explicitly asked.

## The layout

```
PMM.md                            company: offer, segments, routes, alternatives, buying table,
                                  lexicon, strategic tension, data sources, projects index
pmm/<project>/PROJECT.md          scope, object and context profiles, stage, stages covered, decisions, timing, roles, owners,
                                  gates, working hypotheses, checkpoints, deliverables index
pmm/<project>/plan.md             the production plan: written by audit, updated by every command
pmm/<project>/audit-YYYY-MM-DD.md each audit report, kept, never overwritten
pmm/<project>/<template>.md       deliverables, one per template; a second one takes a suffix: <template>-<topic>.md
pmm/<project>/challenge-<topic>.md, compare-<topic>.md
pmm/<project>/gate-<name>.md      the gate deliverables (see gates.md)
pmm/<project>/YYYY-MM-DD-<project_id>.rocket the exchange file for Launchpad, written by export (see exchange.md)
pmm/<project>/exchange/state/      the entries as last exported or taken in, with their ids and revs (never in a zip)
pmm/<project>/exchange/received/   a file received, kept until its questions are settled
pmm/<project>/exchange/sent/       an earlier export moved aside when a new one takes its name
pmm/topics/<topic>/<template>.md  a discipline's work on a topic, outside any project
```

`PMM.md` sits in the folder the user works from (or its parents); `pmm/` sits next to it. The project name is a short slug in lowercase with hyphens, taken from the object ("export-module", "mid-market-entry", "whole-product").

Why two levels: facts about the company (what it sells, to whom, against what) are reused from one project to the next and must not diverge; a project's hypotheses must not leak into the others. Whole-product or whole-company work is a project like any other, whose object is the whole product.

A consultant or founder with no use for a company file can work with `PROJECT.md` alone: company facts then sit in its "Company context" section. When a second project starts, offer to move them into `PMM.md`.

Templates: `PMM.md` from [templates/pmm.md](../templates/pmm.md), `PROJECT.md` from [templates/project.md](../templates/project.md), the plan from [templates/plan.md](../templates/plan.md).

Without a filesystem (Claude.ai, the app), return each file as a document, say which file it is, and ask the user to keep `PMM.md` and `PROJECT.md` in their Project or paste them back at the start of a later conversation.

## The active project

The "Projects" section of `PMM.md` lists every project with its path, object, current gate and status, and marks one as active. `rocket init <project>` creates or reopens a project and makes it active. Every command names the skill version, the active project and its current gate in its first line, except a topic worked apart from the project, whose first line names the topic ("Topics" below) ("rocket <version> · Project: export-module · business case gate, not started"); the version rule is in `SKILL.md`, "Version check".

A project kept out of `PMM.md` for discretion ([objects.md](objects.md)) is active when its folder is the most recently updated under `pmm/`. With no `PMM.md`, a single `pmm/<project>/` folder is the active project. With several and none marked, ask which one (batch: take the most recently updated and say so).

## Template markers

Every template carries a marker on the line after its title: `<!-- rocket:template <name> -->`, where `<name>` is the template file name without `.md`. Copy it verbatim into the deliverable, whatever its language. `PMM.md` carries `<!-- rocket:pmm-schema 3 -->`; `PROJECT.md` carries `<!-- rocket:project-schema 5 -->`. **Schema 4** (since 4.0.0-beta.53, with format 3 of the exchange) names disciplines by their key and gives every decision and checkpoint an identifier, in a decision register and a numbered checkpoint log.

**Identifiers in format 4** (schema 5, since 4.0.0-beta.79). Every entry the skill creates (a decision, a checkpoint, a working hypothesis, a question, a plan line, an idea, a "To confirm" or "No longer holds" line) is cited by the end of its identifier: its type, a colon and four characters (`decision:k7qa`, `checkpoint:3m9x`, `hypothesis:p2vd`, `question:w8fn`, `plan_line:h4tz`, `idea:c6rb`), drawn when the entry is written, in lower case, from `0123456789abcdefghjkmnpqrstvwxyz` (no i, l, o, u). Where a shell is available, draw them with `python3 -c "import secrets; print(''.join(secrets.choice('0123456789abcdefghjkmnpqrstvwxyz') for _ in range(4)))"` (local, no network); otherwise check each character before writing it, and draw again when i, l, o or u comes up; different from every other entry of that type in the project, and never changed. That is all the Markdown writes: the full identifier, a ULID that ends with those characters, is given at the first export and kept in the state ([exchange.md](exchange.md)). When two entries of a type end alike (one arrived from Launchpad), the new one is cited with six characters, then eight; a text written before keeps what it wrote. The readable label of a screen ("Decision 12") is never written in a file. Gate lines of the plan keep their fixed names (`G-CASE`, `G-PATH`, `G-OFFER`, `G-GO`, `G-REVIEW`, `G-REVIEW-2`). **Identifiers written before** (`DEC-S12`, `CP-L4`, `H-3`, `D-invest-S2`, `IDEA-S5`) stay as they are, in the register, the log and free text, for ever: the export keeps them as the entry's earlier identifiers, and both sides find the entry through them. None is created any more, and the origin letter of `PMM.md` ("Origin: S") is no longer used for anything new. **Exchange identity**: `PMM.md` holds one line, `Exchange identity: s-<8 characters from the same alphabet> (<name>)`, drawn once at the first export of the workspace and kept: the person the entries say created them. The register and the checkpoint log are sorted by date, never by identifier: putting a line back at its date is not editing it. A file of schema 4 is read as it is; the next write changes its marker to schema 5 and touches nothing else, and new entries are written as above.

A file of schema 3 is read as it is and brought to schema 5 at the next write, by the rules of [exchange-migration.json](exchange-migration.json) (`v2_to_v3`), and by nothing else: a plan line `D<NN>-<n>` becomes `D-<key>-<n>` exactly as `plan_ids` of [exchange-migration.json](exchange-migration.json) writes it (never restated here, so that both sides give the same identifier), by its old number (08 is `launch`, never `land`; an old 10 goes to `expand` when it serves the review gate, to `land` otherwise; an old 12 becomes `D-operate-<n>`, kept as a retired discipline), its old identifier written after the new one in brackets; references to it in the index, the owners and the "To confirm" list follow; decisions already recorded (gates table, first readings, the triage on the idea's card, "Decided before this project") enter the register, and checkpoints are numbered. When the project has a baseline (`rocket-project.base.json`), migrate it first: the decisions and checkpoints it holds take the inherited identifiers the migrated baseline gives them (`DEC-n`, `CP-n`), so that both sides name them alike; the entries found only here are cited as new entries are (`decision:k7qa`). Free text, gate files and deliverables keep their words, an old identifier included, and an outcome recorded before (continue, accelerate, fix, stop) is never rewritten. One checkpoint records the change and says once that, in the text written before it, `land` meant the launch (now `launch`) and an old discipline number meant the v1 map; the structured lists (the "To confirm" list, the owners) name disciplines by key like the plan. Schema 3 names the stages covered (from, to) instead of pillars, and five gates by what they decide (business case, path, offer, go / no-go, review); a file of schema 1 or 2 is read as it is (Understand is stages 1 and 2, Shape 3 and 4, Launch 5 and 6, Grow 7) and brought to schema 3 at the next write. What that changes, and nothing else: in `PROJECT.md`, the marker, the line "Stages covered" in place of the pillars, the gates table by stage (a gate outside the stages covered leaves the table; the path row says whether the path is in question), the labels of the gate dates, and any status of the index that names a gate ("conditional on the business case decision"); in `plan.md`, the next gate in the header, the column "Stage and discipline" (the stage is that of the gate the line serves), the values of "Serves gate" and the gate identifiers, by the table of [exchange-migration.json](exchange-migration.json); in `PMM.md`, the project's line. The gate files and the deliverables keep their text; one checkpoint records the change. Schema 2 added identifiers that never change once given (`H-n` for working hypotheses, a key per sub-object, `IDEA-n` in `ideas.md`), the "Exchange" line, and the lines for the candidate path, confidentiality and the stage. A schema 1 file is read as it is; the next command that writes it adds the identifiers and the marker, and says so in the checkpoint.

## Finding an existing deliverable (refresh)

Before writing a deliverable, look for one that already exists, in this order:

1. The deliverables index of `PROJECT.md` (template, path, date, status).
2. The marker `rocket:template <name>` in the files of `pmm/<project>/`.
3. The same marker elsewhere in `pmm/` and in other project folders. A deliverable of another project is an input: read it, do not overwrite it; if it must change for this project, write a delta refresh (below), and say so.
4. Files without a marker: the detection rules of [migration.md](migration.md), by title and by section headings, normalised (rocket 3.x files and files written by the `product-marketing` skill, in French or English). One file can yield several index lines, each with its section anchor.
5. Paths the user declares ("our positioning is in docs/positioning.md"): record them in the index with their template name.

When one is found inside the project, refresh it in place; outside the project, by a delta refresh. Interactive, propose the refresh and wait once; batch, refresh it. In place: add the marker if it is missing, keep what still holds, and add a dated line to its "Changes" section. Never overwrite silently.

### Delta refresh: an old deliverable outside the project

When the deliverable to refresh sits outside the project (another project's folder, a rocket 3.x file under `pmm/`, a `product-marketing` file, a path the user declared), do not copy it whole into the project. Write a delta file in the project, `pmm/<project>/<template>.md` (with its marker), which holds:

- a "Base" line: the old file's path and date;
- a "Still holds" list: each section of the old file that remains valid for this project, with its path and anchor (`docs/positioning.md#target-segments`), its status, and why it still holds;
- only what changed: the sections rewritten or added for this project, in full, each with its status and the evidence behind the change;
- a "No longer holds" list, when a section of the old file is contradicted, with the reason.

The old file is left unchanged. The index line points to the delta file and names the base. A later refresh updates the delta; when most sections have changed, propose to turn the delta into a full deliverable.

A deliverable is **to refresh** when a working hypothesis it relies on changed after its date, when evidence it did not see arrived after its date, when a gate decision changed its basis, or when a deliverable or gate file it read was revised after its date. The last case covers `compare` and `challenge` reports: one run on an earlier version of a gate or deliverable is to refresh as soon as that file is refreshed or reopened. When the newer version of that file has already taken in what the report found, mark the report "handled by <file, date>" instead: nothing is left to redo. Mark it in the index; the menu lists it. A new version of the skill does not make a deliverable "to refresh" by itself: the next run of its command lists the angles the new version adds as gaps, and refreshes only if one of them changes the decision. Dated files that are never rewritten (audits, old maturity reports) take the index status "archived".

### Anchors

An anchor is computed from the heading as GitHub does: lowercase; accented letters kept as they are (`#lecture-du-marché`); punctuation removed except hyphens and underscores; each space becomes a hyphen. When the same heading appears twice in a file, the second anchor takes `-1`, the third `-2`. Record the anchor as computed, never retyped.

### Dated files on the same day

An audit, a challenge or a compare written twice on the same day never overwrites the first: the second takes the suffix `-b`, the third `-c` (`audit-2026-11-12-b.md`). The new file opens with what moved since the earlier one.

## The status rule

One rule replaces every other: **nothing is written to a file without a status.**

- A fact carries its source (document, connector and filter, person and date).
- An inferred entry is a hypothesis marked "inferred from <source>". `init` may write it.
- Apply the ground rules in SKILL.md before promotion. Date the change and retain the evidence. User confirmation proves what was reported or authorized within the person’s remit.
- An opinion carries whose it is.

A claim that cannot carry any of these is not written.

## Language

- Answer in the language of the request, not in the language of the files read.
- The project's language is set at `init` from the first request and recorded in `PROJECT.md`. Deliverables follow it: headings, table headers and labels included. It changes only on explicit request. A request in another language gets its answer in that language and one line asking whether to switch the project's deliverables (batch: keep them as they are).
- Templates are written once, in English. Keep the deliverable name in English and translate the section headings into the project's language and keep the same translation across all of the project's deliverables: the first deliverable sets them, the next ones reuse them.
- Every value taken from a closed list stays in English, in every file: statuses, decisions and verdicts (pursue, study, go), readings (met, strong, not conclusive), fact, hypothesis and opinion, priorities, plan IDs. A page written for a decider may add the translation in brackets the first time.
- The "Exchange" line of `PROJECT.md` stays in English, labels included.
- Stay in English too: command, stage, pillar and discipline names, deliverable names (the title of each template and gate deliverable, for example "Buying Table", "Messaging house", "Business case", "Go / no-go"), file names, template markers, plan IDs. Only the sections and labels inside a deliverable follow the project language. Project files follow the same rule: the section headings of `PROJECT.md`, `plan.md` and `ideas.md` ("To confirm", "Questions for you", "Checkpoints") are translated once and kept; the status values the commands read (ready for decision, awaiting inputs, to refresh, handled by) and the plan IDs stay in English. Version numbers appear in the first line of the answer and in "Changes", never in the body of a file written from now on; dated files written earlier (audits) keep theirs, since they are never rewritten.

## The stage line

The decisions section of `PROJECT.md` carries the step and the stage the project stands at: the stage being worked towards the first decision not yet taken, and the step that holds it, which is what the user sees and where `rocket` alone resumes. `init` sets it; a command that records a decision updates it; an iterate or a pivot sets it to the stage it reopens.

**Files written before 4.0.0-beta.97** are read as they are and never rewritten for the vocabulary: a section headed "Gates" is the decisions section, a gates table is the decisions table, a "Stage of the journey" line is the stage line (the step follows from it), `gate-*.md` files keep their names. New sections, rows and files use the new words. An existing row or line that is updated keeps its label and changes only its value ("| 2. Business case | decided |"), with one exception: the stage line, when it changes, is written in the new form ("Step the project is at: Prepare to launch (stage 5, readiness)"), since it is what `rocket` reads to resume. Nothing else is touched. **An earlier step command** used for the first time in a project (`triage`, `problem`, `readiness`, `entry`, `review`) adds one progress line, "`<old>` is now part of `<new>`", the only trace that the change was said. A batch that works ahead under a condition reads the matrix of [journey.md](journey.md) at the stage it is working on.

## Topics: a discipline's work outside a project

A discipline command given a standalone topic, or on a subject the user does not tie to the active project, works on that topic alone: no stage, no gate, no plan. If a user explicitly ties an Assist request to an active project, use its context without silently running a stage or updating project files.

**A topic leaves the active project alone.** When the user says a question is unrelated to the project, the answer neither names the project nor borrows its setting (its customers, its vocabulary, its examples). Even with a project active, a topic may read `PMM.md` for the company's facts, never the project's working hypotheses unless the user ties the two, and it writes nothing in the project's files. When it is unclear, take the topic if the work does not need to change the project; ask once, only when the answer would differ.

**The depth follows the level** (`SKILL.md`, "Two levels: Assist and Decision"). In Assist, the default for an ordinary question or draft whether or not a project is active, the answer comes first: a recommendation or complete draft, reasons that matter, and only material assumptions flagged with their status. No fixed number of assumptions, no mandatory file, audit, owner, or project update unless requested. When the stakes are heavy (money committed, a price policy, a regulated matter, a major launch), offer Decision in one sentence; the user chooses. In Decision: what happens without it, the figures from the team, the sources, the evidence against and the low case, the risks, who decides, and a recommendation labelled opinion with its confidence and its conditions; at that weight, offer `rocket init`. To test a reasoning or a draft rather than answer it, the command is `challenge`: in Assist to review a text or an idea, in Decision when asked or when it tests a gate or a business case.

When the user asks to keep it, its deliverable goes to `pmm/topics/<topic>/<template>.md`, with its marker, its statuses and its "Changes" section, like any other. The first line of the answer reads "rocket <version> · Topic: <topic> · <command>". The topic's name is a short slug taken from the subject; its language is that of the request. With no `PROJECT.md` to hold them, only material uncertainties stay alongside the answer or in a requested deliverable. Do not manufacture open questions, owners or a plan line for standalone help. A topic is not exported to Launchpad. When it turns out to belong to a project (a `produce` draft may be explicitly saved to a project, but is never automatically approved or promoted to a gate decision), `init` or the project's command indexes it there as a deliverable, with the date it was first written, and the file moves to the project's folder.

## The "To confirm" list

`PROJECT.md` holds one "To confirm" list: every inferred entry not yet confirmed, wherever it sits (a project file, a deliverable, `PMM.md`), one line each with the entry, the file and section where it sits, what it was inferred from, and who can confirm it. When one section holds many inferred entries from the same source, one line for the section is enough, naming the entries in a few words (not only their count) and who can confirm them. Every command refreshes it before closing: it adds the inferred entries it wrote and removes those confirmed or established by a second source. Nobody counts them by hand; the list is the count.

## PMM.md written by several commands

`init`, batch mode and migration all touch `PMM.md`. The rule that settles them:

- **`init` may always add** the "Projects" section and the project's line to a `PMM.md` of an older schema (schema 2, schema 1, or no marker), in batch or interactive mode. It touches no other section and does not change the schema marker.
- **Batch mode never moves or rewrites** anything else in an older `PMM.md`: other sections are read in place, as they are.
- **Migration of the rest** (renaming sections, moving project-like content, archiving the last audit, the schema marker) is proposed, not done, in batch mode: it goes to "Questions for you". Interactive: proposed once, done after agreement ([migration.md](migration.md)).

## Owners

`PROJECT.md` holds a light owners list: one line per decision or deliverable that needs one, with one named person, their role on it (decides, recommends, supplies the material) and the date. One decision, one named owner: a team, a pair or a committee is flagged as no owner. There is no RACI command; the plan's "Owner" column and this list are enough for a project.

## Batch mode

Triggered by `--batch`, by a request such as "no questions", "async", "do it all", "sans questions", "en asynchrone", "fais tout", or by a one-shot context. In an interactive session, a round of questions that gets no answer switches the rest of the command to batch rules; say so.

1. **No question, no wait.** Ask nothing and wait for no go between passes or commands.
2. **Every assumption carries a status.** Write it as a hypothesis "inferred from <source>", or "method default, unconfirmed" only for an explicit method convention kept outside factual fields (decider "to confirm", tier proposed at 2 when nothing argues for another). Nothing inferred is presented as confirmed.
3. **Run what was asked, in causal order.** The stages asked for, in order, then each gate file. Save every file, update the plan and the index.
4. **Write the checkpoints instead of waiting for them.** After each deliverable, a dated line in the "Checkpoints" section of `PROJECT.md`: what was produced or recommended, which working hypotheses changed, what the next step will use.
5. **Never cross a gate**, the path gate included ([path.md](path.md), "Two gates in one file"), nor a confidentiality rule of the project ([objects.md](objects.md)). A batch returns the gate deliverable with its recommendation and the status set by [gates.md](gates.md), step 9 ("ready for decision" or "awaiting inputs"), names the decider, and never marks a gate decided nor declares a go. Work that would reopen a decided gate is noted in the gate file as "pending review by the decider", and the gate is left as it is ([gates.md](gates.md), "Reopening a decision"). If later stages were asked for, it continues on the stated hypothesis that the pending recommendation is accepted, and marks every downstream deliverable "conditional on the <gate> decision". If the recommendation is to stop or park, it stops there and says what it did not run. If it is reshape with a test to run first, it stops there too. After a gate "awaiting inputs", it runs to the next gate in full; for the gates after that it writes the gate file only, and the plan lines say what each deliverable waits for. If it is reshape to a narrower object, it runs the later stages on the reshaped object only, and puts the reshape's test first in the plan as a blocking prerequisite of the next gate.
6. **End with "Questions for you".** The questions live in `PROJECT.md` only, ranked by impact on the decision, each with its identifier (`question:w8fn`), why it matters, the default used meanwhile, and the command that will close it. The reply lists the new or changed ones by ID; deliverables, audits and gate files cite the IDs and never restate the questions. Then point to the "To confirm" list of `PROJECT.md`, refreshed by this run.
