# Project: [name]
<!-- rocket:project-schema 5 -->

Written by `rocket init`, read and updated by every command. Every entry carries a status: fact (source), hypothesis (inferred from <source>), opinion (whose).

Language: [en, fr or another] · Last updated: [date] by [who] · Mode: [interactive or batch]

Exchange: format 4 · project_id [none yet, or the ULID] · last export [none, or date, file name] · last read [none, or date, file name] (written by `rocket export` and the import; see `reference/exchange.md`)

## Scope

| Field | Content | Status |
|---|---|---|
| Object (new product, feature, evolution, offer change, segment entry, repositioning, whole product) and one sentence | | |
| Candidate path, when not simply to build (to buy, to partner), and the profiles read | | |
| Confidentiality (open; inside the company only; or restricted: who may know, the code name and, here only, the real name) | | |
| One decision or several? Sub-objects, one line each with its key (A, B, …; never reused), what and for whom, each decided on its own at the business case decision | One decision, or: | |
| Context profile: ownership (own product, third-party product hosted or distributed, white label; mixed allowed, one line per part) | | |
| Context profile: regulated activity (none, or which: money held or moved, credit, insurance, health, personal data, minors' data, licence) | | |
| Context profile: revenue (subscription, usage, commission or revenue share, one-off, in-app purchases, advertising, included with no direct revenue) | | |
| Context profile: customer (B2B, B2C, B2B2C, two-sided) | | |
| Context profile: route (self-serve, assisted sales, partners or prescribers, app stores, marketplace) | | |
| Steps covered, from one to another (1 Explore to 6 Launch & learn; the stages inside are recorded too, 0 intake to 7 review) | From: · To: | |
| Decision expected at the end | | |
| Tier: proposed at init when the project covers stage 5, else at the offer decision (1, 2, 3, with the reason); frozen at the offer decision | Proposed: · Frozen: | |
| What exists already (documents, connected sources, earlier deliverables) | | |

## Commitment and context

Economic intent: ____ · Maturity and dated evidence: ____ · Investment exposure and reason: ____ · Parent launch if grouped: ____
Proposed commitment by object: ____ · Authorized scope or pending: ____ · Decider, date, evidence, cap and next check: ____

## Timing

| Milestone | Date or relative day | Status |
|---|---|---|
| Release day (D0) or beta opening (a purchase or a partnership: the announcement) | | |
| Decision dates (business case, path, offer, go / no-go, review; "same date" allowed) | | |
| Date the decision is needed | | |

Days in the plan are counted from D0 (D-42, D0, D+30). With no release date, they are counted from the next decision date.

## Decision roles

| Decision | Who decides | Who recommends | Who must agree (blocking or consulted; their answers are recorded in the launch plan, section 5) | Status |
|---|---|---|---|---|
| Each decision of this project | | PMM | | |
| The solution (ready to ship) | PM: | | | |
| Going to market (ready for market) | PMM: | | | |
| Price and entitlements | Revenue owner: | PMM feeds it | | |
| Announcement date, inside the window the go opens | Marketing (a purchase: whoever leads it; a partnership: the two companies together): | | | |
| When the path is to buy or to partner: who leads the purchase, or negotiates for us | | | | |
| Certification of the measure | Data: | | | |

## Owners

One line per decision or deliverable that needs an owner. One named person; a team, a pair or a committee is no owner.

| Item | Owner | Role (decides, recommends, supplies) | Since |
|---|---|---|---|

## Decisions

One word each: the detail lives in the decision file. Step the project is at (1 Explore, 2 Make the case, 3 Choose the path, 4 Design the offer, 5 Prepare to launch, 6 Launch & learn) and its stage (0 intake, 1 problem and market, 2 business case, 3 path, 4 offer, 5 readiness, 6 market entry, 7 review): ____ (the step being worked: the one whose decision comes next)

Explore, the one-hour draft (`draft.md`): its current version and date, and who was asked "where is it wrong?" ("not covered" when the project starts after stage 1): ____

Explore, the problem (established, established in part, not established), with the first use case, what is missing and its status ("not covered" when the project starts after stage 1): ____

| Decision (only those of the steps covered) | Status (not started, draft, in progress, awaiting inputs, ready for decision, decided, reopened) | Deliverable | Recommendation (one word; "open" for a review left open) | Decision, by whom, date (its identifier) |
|---|---|---|---|---|
| 2. Make the case | | decision-business-case.md | | |
| 3. Choose the path (in question: yes or no; when no, the path and why nothing lighter would do, decided with the offer) | | decision-offer.md | | |
| 4. Design the offer, tier frozen (or not applicable: the reason, by whom, date) | | decision-offer.md | | |
| 5. Prepare to launch: go / no-go | | decision-go-no-go.md | | |
| 6. Launch & learn: the review | | decision-review.md | | |

Decided before this project, when it starts after Make the case, one line per decision (which decision, what, by whom, date; no file). One with no author or no date is a working hypothesis, not a decision: ____

Decision register: every decision a person took on this project, sorted by date; a line is never edited or removed (an outcome left unset is completed once the decider confirms it; an identifier changes only in a merge), a decision reopened and taken again adds a line. A review left open (measure, threshold, reread date) is not a decision and has no line here.

| ID (decision:<4 characters>, never changed; an older DEC-… kept as written) | Also (another identifier of the same entry) | Decision (Explore result, a step's decision, rollout check, tier frozen, Feature Bible change) | Sub-object | Rollout phase | Outcome (for an iterate or a pivot, the step it reopens) | By | Date | Recorded (here, in Launchpad) |
|---|---|---|---|---|---|---|---|---|

## Working hypotheses

The assumptions several deliverables share: segment, alternative, promise, offer and price, route, date, threshold, owner. One line each.

| ID (hypothesis:<4 characters>, never changed; an older H-… kept as written) | Hypothesis | Status | Owner | Used by | Last change (date, what) |
|---|---|---|---|---|---|

## Checkpoints

The project's single dated log, one line each, `checkpoint:<4 characters> · date · text`, sorted by date (an identifier never changes; an older `CP-…` stays as written, and a merge reads `CP-Lof2 (also CP-S1) · date · text`): after each deliverable or command, what was produced or recommended, which hypotheses changed, what the next step uses, and any change to this file. In batch mode it replaces waiting for a go. Deliverables keep their own "Changes" section; this file has no other log.

## Questions for you

Ranked by impact on the decision. Each question lives here only, with its identifier (`question:<4 characters>`, the same as in `plan.md`; an older Q-… kept as written); decision files and deliverables cite the ID instead of repeating the question.

| ID | Question | Why it matters | Default used meanwhile | Command or person that will close it | Answer, by whom, date (the line stays once answered) |
|---|---|---|---|---|---|

## No longer holds

Figures, hypotheses and readings withdrawn, with the date, the reason and every file where a "withdrawn" note was added.

| Date | What is withdrawn | Why | Files annotated |
|---|---|---|---|

## To confirm

Every inferred entry not yet confirmed, wherever it sits. Refreshed by each command: new inferred entries added, confirmed ones removed. The list is the count.

| Entry | Where (file and section) | Inferred from | Who can confirm |
|---|---|---|---|

## Deliverables index

One line per deliverable the stages covered use; a file holding several templates gets one line per template, with its section anchor. A delta refresh names its base. Material found that the stages covered do not read goes on one line at the end, "Other material found", with its paths.

| Template | Path (and anchor) | Base, for a delta refresh | Status (draft, in progress, awaiting inputs, ready for decision, decided, validated, to refresh, handled by <file, date>, archived, pending review by the decider; a decision file takes its decision's status) | Last updated | Evidence date it rests on |
|---|---|---|---|---|---|

## Company context

Only when there is no `PMM.md`: the company facts this project needs. Offer to move them to `PMM.md` when a second project starts.
