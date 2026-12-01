# Plan: [project]
<!-- rocket:template plan -->

Written by `rocket audit`, updated by every command that produces, refreshes or closes a line. One line per deliverable the decision needs. Framing lines are produced by the skill; asset lines are support deliverables the skill can draft on request, which the responsible team reviews and approves; listing one never means drafting it.

Next decision: [step and decision, date] · Decider: [name] · D0: [date or none] · Tier: [proposed or frozen, n]

## Lines with no owner

These are the lines that make projects fail. Settle each one before its due day.

-

## Lines

Two views; use one per plan. **Compact**, for a project that runs one step to its decision: seven columns, the others implied (stage: that one; serves decision: its decision; PMM role and actors: in the line's "Deliverable" cell when they differ from "recommends"). **Full**, for several stages, or when a line serves an earlier decision or needs its actors listed. Switch to the full view as soon as a second decision is covered; keep the IDs.

### Compact view (one step to its decision)

| ID | Discipline | Deliverable and what it is for (type: framing or asset) | Priority (P0 to P3) | Due | Owner | Status and file |
|---|---|---|---|---|---|---|
| G-CASE | Decision | Preliminary business case: pursue, reshape, park or stop (framing: decision) | P0 | | | decision-business-case.md |
| D-market-S1 | market | | | | | |

### Full view

| ID | Step (stage) and discipline | Type (framing: decision or analysis; asset; input) | Deliverable and what it is for | Serves decision | Priority (P0 to P3) | Due (relative to D0 or to the decision) | PMM role (owner and autonomous, owner with support, supplies the material, recommends, not involved) | Actors | Owner | Status (to do, partial, done, to refresh) | Current state | File |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| G-CASE | 2 · decision | Framing: decision | Preliminary business case: pursue, reshape, park or stop | business_case | P0 | | Recommends | | | | | decision-business-case.md |
| plan_line:h4tz | 1 · market | | | | business_case | | | | | | | |

ID: `plan_line:<4 characters>` for every line but the decision lines, drawn when the line is written (`reference/project.md`); its type says what it is: framing (a deliverable of the discipline its stage names), asset (another team produces it), input (a cost, a figure, a document, a test result expected from the team or from outside, with who supplies it), or a `compare` or `challenge` run. A line written before keeps its older identifier (`D-invest-S3`, `A-S2`, `I-S1`, `C-S1`, and a `D07-3` in brackets after its own), for ever. `G-CASE`, `G-PATH`, `G-OFFER`, `G-GO` and `G-REVIEW` for the decision lines (`G-REVIEW-2`, `G-REVIEW-3` for the reviews that follow); "Serves decision" takes `business_case`, `path`, `offer`, `go_no_go` or `review`. Questions to the decider live in `PROJECT.md` (`question:<4 characters>`), not as plan lines. IDs are never reused, even when a line is dropped. Priority: P0 is needed before the decision it serves; P1 from D0 to D+30; P2 from D+30 to D+90; P3 until the next decision. The next line to run is the first P0 line of the current decision. With no D0 and no decision date, the Due column holds a calendar date or "not set". A line marked "handled by <file, date>" is closed: it keeps its ID and takes no priority. PMM role: owner and autonomous, owner with support, supplies the material, recommends, not involved.

## Changes

| Date | What changed | Evidence behind it |
|---|---|---|
| | | |
