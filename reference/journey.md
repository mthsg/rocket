# The journey: from an idea to revenue

The spine of the method, and its unit of work. The user sees six steps (`SKILL.md`, "The journey: six steps"): Explore holds stages 0 and 1, Launch & learn holds 6 and 7, and each other step holds one stage. This file keeps the stages, which carry the mechanics; in a reply, name the step. A project travels eight stages, from the moment an idea comes in to the review that reads the money it made. Each stage asks one question and says which of the twelve disciplines it involves. No stage belongs to a discipline or to a pillar: `invest` works at intake and at the path, `distribute` at the problem and at the offer. The pillars are only the map of what a product marketer knows how to do; the journey says when each skill is needed, and when it is too early.

Load this file to place a project (which stage, which decision next), to choose the disciplines a stage needs, and whenever a command is asked for at a stage where its discipline is marked "not yet".

## The stages at a glance

<!-- @generated glance -->
| # | Stage | The question | Ends on | Who decides | What a yes authorises | Command |
|---|---|---|---|---|---|---|
| 0 | Intake | Does this idea deserve a study? | Verdict: study, merge, park, drop | Whoever owns the roadmap | A study, within the envelope and by the date that person gives | `triage` |
| 1 | Problem and market | Is there a problem worth sizing: who has it, how hard, what do they do instead? | A checkpoint: established, established in part, not established | Nobody: the user states it | The sizing work of stage 2 | `problem` |
| 2 | Business case | Is it worth pursuing, against doing nothing and against the best other use of the same means? | **Business case gate**: pursue, reshape, park, stop | The project's decider | The work on the path and the offer and the tests named, not the build | `case` |
| 3 | Path | What is the smallest and best way to deliver it: nothing new, build, buy, partner, or a mix? | **Path gate**: nothing new, build, buy, partner, mix | The decider, with the PM and whoever holds the money | The first tranche on the chosen path | `path` |
| 4 | Offer | What do we sell, to whom, against what, with what promise, at what price or in which plan, through which route? | **Offer gate** | The decider; the revenue owner signs price and entitlements | The build to market, the launch brief | `offer` |
| 5 | Readiness | Can we actually bill, and is the field ready? | **Go / no-go gate**: go, no-go | The PMM owner pronounces it, for the decider | The announcement and the enablement | `readiness` |
| 6 | Market entry | Does the market see, understand and reach the offer? | First reading: expand, hold, roll back; no gate | The PMM owner, under the runbook's rollback rule | The next phase of the rollout | `entry` |
| 7 | Review | What revenue or retention movement did this produce, and what do we change? | **Review gate**: scale, iterate, pivot, maintain, sunset | The decider | The next tranche, or the money moved elsewhere | `review` |
<!-- @end glance -->

Five gates, each named by what it decides, plus the triage verdict before them. A decision authorises the next stage and nothing beyond it. The envelope that comes with a yes (budget, people, date) is recorded in the decider's words, with the date; the skill never sets it.

A stage command runs its stage on the active project: the disciplines that lead it, the one question each contributing discipline answers, then the gate file when the stage ends on one. Each stage has its own file, with the rules of its gate; the protocol common to all is in [gates.md](gates.md). The question of the stage is the reflex question every deliverable produced at that stage must answer.

## The matrix: which disciplines, at which stage

**L** leads the stage: its deliverable carries the decision. **c** contributes: one question answered, a refresh or an input, not a full deliverable. **·** not yet: running it now would decide something the stage cannot decide.

<!-- @generated matrix -->
| Discipline | 0 Intake | 1 Problem | 2 Case | 3 Path | 4 Offer | 5 Readiness | 6 Entry | 7 Review |
|---|---|---|---|---|---|---|---|---|
| 01 `market` | c | **L** | **L** | c | c | · | · | c |
| 02 `compete` | c | **L** | c | c | c | c | c | c |
| 03 `buyers` | c | **L** | c | c | c | c | · | c |
| 04 `position` | · | · | · | c | **L** | c | c | c |
| 04 `message` | · | · | · | · | **L** | c | c | c |
| 05 `distribute` | · | c | c | c | **L** | c | c | c |
| 06 `price` | · | · | c | c | **L** | c | · | c |
| 07 `launch` | · | · | · | · | c | **L** | **L** | c |
| 08 `demand` | · | · | · | · | c | c | **L** | c |
| 09 `land` | · | · | c | · | c | c | **L** | c |
| 10 `expand` | · | · | c | · | · | · | · | **L** |
| 11 `loop` | c | · | · | · | · | c | c | **L** |
| 12 `invest` | c | · | **L** | **L** | c | c | · | **L** |
<!-- @end matrix -->

Read a column to staff a stage; read a row to see where a discipline works across the project. Discipline 04 has two commands, `position` and `message`. Who decides, who must agree at each gate and when the reviews are held is not a discipline: each stage carries it (its governance, in the matrix), written in `PROJECT.md`; organising the function and the company stays outside this skill. A number is a display order: `invest` (12) leads the business case and the path. The same matrix, readable by a program, is in [journey-matrix.json](journey-matrix.json).

The object profile can move a line ([objects.md](objects.md)): for an offer change `price` leads stage 4 alone, for a repositioning `compete` and `buyers` lead stage 1.

In stage and gate work (in Assist, see `SKILL.md`: answer without changing the project), when a command is asked for at a stage where its discipline is "not yet", do not refuse: say in one line what the stage cannot decide yet, run the part the stage allows (the "not yet" line of the stage's file says which), and name the stage where the full deliverable belongs. Where the line names no part, the part allowed is to collect, not to design: record what that discipline will need (the customer's own words for `message`, prices already paid for `price`, routes already used for `distribute`) and stop there. Read only this file for it, not the discipline's reference. The part allowed produces no deliverable file, like the one question a contributing discipline answers at a stage: it is written as working hypotheses in `PROJECT.md` and as a checkpoint, and as a dated revision of the current gate file only when it changes one of its readings.

## Stage by stage

Each stage has its own file, named after its command, which holds everything the stage needs: what comes in and what leaves, the disciplines that lead, contribute and wait, how to run it, the rules of its gate and its traps. A stage command loads its file and the protocol of [gates.md](gates.md); it does not need this one.

| Stage | File |
|---|---|
| 0 Intake | [triage.md](triage.md) |
| 1 Problem and market | [problem.md](problem.md) |
| 2 Business case | [case.md](case.md) |
| 3 Path | [path.md](path.md) |
| 4 Offer | [offer.md](offer.md) |
| 5 Readiness | [readiness.md](readiness.md) |
| 6 Market entry | [entry.md](entry.md) |
| 7 Review | [review.md](review.md) |

## How the journey bends

- **By object.** A feature, an offer change, a segment entry and a repositioning travel the same stages, whether built, bought or delivered with a partner; what each stage weighs, who decides and what "day 0" means change. See [objects.md](objects.md).
- **By context.** App stores, consumers, a partner-held product, a regulated activity, usage or commission revenue add passes at every stage. See [profiles.md](profiles.md).
- **By size.** Depth is proportional to what is at stake and to how reversible the move is: an optimisation of something that exists can pass stages 1 to 4 in one sitting, each on a few lines; a structural bet takes each stage at full depth. The stages are never skipped silently: a stage passed in one line says why.
- **Entering mid-journey.** A project often arrives at stage 5 with a date. Start where it is; the audit lists the earlier stages as upstream gaps and gives a P0 line to those that block the next decision ([audit.md](audit.md)).
- **Going back.** New evidence can reopen an earlier decision; the rules are in [gates.md](gates.md), "Reopening a decision".
- **Mandatory objects.** A legal, security or contractual obligation does not need a revenue case: it is recorded as mandatory with its source and deadline, and the journey asks only for the most efficient way to comply (stage 3) and how to carry it to customers (stages 4 to 6).
- **Exceptions, named in advance.** An urgent fix goes out at once and the functions are told afterwards. A purely technical change with nothing visible to customers passes on one line. A closed beta takes a light readiness, the full one before general availability. A date fixed by contract keeps every stage and shortens the delays. Any other shortcut is a written decision of the decider, kept and reviewed, so that the exception does not become the rule. An exception that applies is written on the scope line of `PROJECT.md`.
- **Alongside product discovery.** Stages 1 to 4 run next to the product team's own discovery (framing, observing, prototyping, testing). The journey does not replace it: it brings the market, the economics and the offer to the same decision.

## Rules that hold at every stage

1. **One decision, one decider, one record.** Each decision is written where it was prepared: the idea's line, or the gate file's decision record.
2. **The same hypotheses travel.** Segment, alternative, promise, price, route, date and threshold live in the working hypotheses of `PROJECT.md`; every stage reads them and says what it changed.
3. **Evidence rises with the stakes.** What was an opinion at intake must be a sourced fact by the go; each stage names the assumption it rests on most and the cheapest evidence that would refute it.
4. **The closing question of every decision**: what would we have to learn to change it?
5. **Nothing stays funded without a review.** A project past its go has a next review date and an owner until it is stopped or folded into the product's regular reviews.
6. **Who must agree is known before the gate.** For each decision, each function concerned is either a blocking approver or consulted (asked, answer recorded, not blocking), named once. How long each has to answer is agreed with them, never set by the skill. The user of this skill, the product marketer or the product manager, asks each function and records its answer themselves, with who gave it and when: the skill routes nothing, and no function signs in a tool. Who is responsible, accountable, consulted and informed along the whole chain is the organisation's matter; the journey only needs to know who must agree at each gate.
7. **A refusal names what would lift it.** A function that blocks says what must change for it to agree; a refusal with no condition does not stand. A refusal on a legal or regulatory ground is not open to arbitration.
8. **A gate that never stops or reshapes anything is not a gate.** Count what each gate sent back; and watch that the journey does not lengthen the time from idea to market, which is the measure it must not degrade.
