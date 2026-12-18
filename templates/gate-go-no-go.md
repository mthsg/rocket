# Go / no-go to market: [object]
<!-- rocket:template gate-go-no-go -->

<!-- For existing operations without a new launch replace launch-only rows with the operating record from lifecycle section 5. Distinguish review permission, operations and launch. No inferred tier or signer. See reference/lifecycle.md. Apply only relevant supplemental rows and merge with existing sections. Do not copy this note. -->

<!-- Prepare to launch: the go / no-go decision (step 5, stage 5, `rocket prepare`), written to the project as `decision-go-no-go.md`. Light for a small change (release note, support told), complete for a new offer (billing, sales, support). In the file, say decision and rollout check, never gate or first reading. The skill frames the launch and structures the Feature Bible; the teams own and approve the Feature Bible's content (the skill drafts a section on request). Every entry carries a status: fact (source), hypothesis (inferred from <source>), opinion (whose). Rules: `reference/readiness.md`. Do not copy this comment into the deliverable. -->

Project: · PMM owner: · Decider: · D0: · Tier (frozen on ____): · Status: [draft, in progress, awaiting inputs, ready for decision, decided, reopened] · Conditional on: [none, or the offer decision]

## 1. For the decider

The recommendation, labelled opinion, in two sentences, with the evidence behind it. This section reads on its own; the detail below does not repeat it.

Go, or no-go with its written reason and a review date. A no-go blocks the announcement and the enablement, not the technical release. If the date cannot move: ship on the date as a Tier 3 and keep the orchestration for when the inside is armed.
- For decision:
- Missing inputs (who supplies each, by when), when the status is "awaiting inputs":
- For information:
- Risks:
- What remains to do:
- Decider and date asked:

## 2. Framing documents

| Document | File | Status | Signed by |
|---|---|---|---|
| Launch brief and tier | launch-plan.md, sections 1 and 2 | | PM, PMM |
| Phasing and landing definition | launch-plan.md, sections 3 and 4 | | |
| Readiness by function | launch-plan.md, section 5 | | |
| Assets by tier, with their owners | launch-plan.md, section 6 | | |
| Work-back | launch-plan.md, section 7 | | |
| Go / no-go criteria and day-0 runbook | launch-plan.md, section 8 | | |
| Review dates | launch-plan.md, section 9 | | |
| Feature Bible structure | launch-bible.md | | |
| Investment line, if the build is not yet underwritten | investment-line.md | | |
| Runway brief, if the tier needs one | demand-engine.md | | |

## 3. Go / no-go criteria, written before

The path profile can replace or add criteria (`reference/objects.md`): the announcement of a purchase is read on its own short list; a launch with a partner adds agreement signed, partner ready, handover tested.

| Criterion | Evidence required | Evidence on hand | Met (met, not met, unknown) |
|---|---|---|---|
| The offer can be billed: plan in the billing tool, test invoice | A real test invoice | | |
| Sales, support, CS and partners can carry it | A seller's recorded pitch, published articles, partners briefed | | |
| Legal and data validated | Written validation, dated | | |
| Adoption threshold written and instrumented | Threshold, event, denominator, window, baseline, dashboard | | |
| Feature Bible sections due before D0 validated by their owners | Feature Bible structure statuses | | |
| The tier is frozen by the person the decision roles name | The tier and who froze it, with the date | | |
| [Criterion the context calls for] | | | |

## 4. Feature Bible structure status

Sections validated, late, with no owner (from `launch-bible.md`):

## 5. After the go: rollout checks

Planned on ____ (the date of section 9 of the launch plan, set by the PMM owner; one line per phase when there are several), read by the PMM owner: access to the offer, billing on real orders, incidents, first use, first objections, questions the Feature Bible did not answer. Outcome: expand to the next phase, hold, or roll back under the runbook's rule. Recorded as a checkpoint in `PROJECT.md`.

## 6. Blind spots and questions

## Decision record

Decision: GO / NO-GO · Communicated by (only if reported; otherwise leave blank): ____ · Decided by: ____ · Date: ____ · Differs from the recommendation: [no, or the risk it accepts] · Review date if no-go: ____ · Announcement date set by Marketing, or by whoever the object profile names: ____

## Revisions

On the day of the decision, each criterion reread as it then stands, in one dated line (the table above stays as written). A decision reopened by later work on the same decision (a compare, a challenge, new evidence) gets a dated revision here: what was found, which condition or recommendation it moves, the revised recommendation (opinion, labelled). Batch: a dated line "pending review by the decider" with the gap, and nothing else changes. Rules: `reference/gates.md`, "Reopening a decision".

## Changes

| Date | What changed | Evidence behind it |
|---|---|---|
| | | |

## Existing operation without a new launch

Use this block in place of launch-only rows. Keep the decision record open unless the specific action was approved.

| Control | Dated evidence and coverage | Gap and decision affected | Responsible person or proposed check |
|---|---|---|---|
| Live version, scope, eligibility and exposure | | | |
| Support, liabilities and avoidable cost | | | |
| Incidents, escalation and safe withdrawal | | | |
| Existing observations and access | | | |
| Review window and trigger | | | |
