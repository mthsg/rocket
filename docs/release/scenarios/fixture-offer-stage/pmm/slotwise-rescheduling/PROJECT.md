# Project: slotwise-rescheduling
<!-- rocket:project-schema 5 -->

Written by `rocket init`, read and updated by every command. Every entry carries a status: fact (source), hypothesis (inferred from <source>), opinion (whose).

Language: en · Last updated: 2026-12-01 by rocket offer, for Léa Dubois · Mode: interactive, run to the gate on request

Exchange: format 4 · project_id none yet · last export none · last read none (written by `rocket export` and the import; see `reference/exchange.md`)

## Scope

| Field | Content | Status |
|---|---|---|
| Object and one sentence | Feature of the existing Pro plan: the clients of Pro customers can change a visit without repeated calls to the dispatcher. Rescheduling only, not self-service booking in general. | Fact (problem restated and confirmed by Claire Martin, VP Product, relayed by Léa Dubois, 2026-12-01) |
| Candidate path, when not simply to build, and the profiles read | To partner: SlotLink, a scheduling-portal partner, connected through its API; build of an in-house portal ruled out by the cap. Profiles read: Feature, To partner; context profile "a product held by a partner" for the portal | Fact (Tom Girard and Marc Petit's comparison, reported by Léa Dubois, 2026-12-01). Path gate awaiting inputs |
| Confidentiality | Inside the company only, while any partner discussion is not public: open inside Slotwise, nothing said outside it about a partner. No partner is named in the files. | Default, no source (objects.md, partnership under negotiation) |
| One decision or several? | Two sub-objects, each decided on its own at the business case gate (fact, Léa Dubois, 2026-12-01, answer to `question:q9ga`). **A**: the rescheduling capability in Pro, for Pro customers and their clients (Finance drivers: integration, support, GTM, 12 incremental customers in year one). **B**: the further enhancement proposed after launch (Finance: €25,000 development, 3 additional customers a year). | Fact for the split (Léa Dubois, 2026-12-01). B is only meaningful if A is pursued (opinion, rocket) |
| Context profile: ownership | Own product (Slotwise), with the customer-facing portal run by SlotLink (mixed). | Fact (Léa Dubois, 2026-12-01) |
| Context profile: regulated activity | Personal data: the clients' names, addresses and visit slots would be shown to and changed by people who are not Slotwise's customers, and may pass through the partner. | Hypothesis, inferred from the nature of the object; to confirm with the data protection owner (`question:p8ec`) |
| Context profile: revenue | Subscription. The capability is optional within Pro with no price change, so it earns nothing directly: it must pay through deals won and customers kept. | Fact (slotwise-context.md: optional, no pricing change); "must pay through wins and retention" is the consequence |
| Context profile: customer | B2B2C or B2B2B: Slotwise sells to field-service companies, the capability is used by their own clients (households or businesses: unknown). | Hypothesis, inferred from slotwise-context.md |
| Context profile: route | Assisted sales, at least in part. | Hypothesis, inferred from the CRM lost-deal notes (`question:x3pn`) |
| Stages covered, from one to another | From: 1 (problem and market) · To: 7 (review, 12 months after launch) | Fact (Léa Dubois, 2026-12-01). Stages 3 onwards run only if the business case gate says pursue; Claire Martin's approval covers the study only |
| Decision expected at the end | Next: business case gate, per sub-object (pursue, reshape, park or stop). Last: the review gate 12 months after D0 (scale, iterate, pivot, maintain, sunset). | Fact (Léa Dubois, 2026-12-01) |
| Tier | Proposed: 2 · Frozen: proposed for freezing at 2, by Claire Martin with the offer decision | Opinion, rocket: visible improvement of Pro, one segment, no price impact; Tier 1 criteria not met and no case clears (launch-plan.md, section 2) |
| What exists already | slotwise-context.md (company context, discovery set summary, Finance driver estimates); idea card `idea:r7sk` in `pmm/ideas.md` with the triage reading and first arithmetic on the Finance drivers. No deliverable of any template yet. | Fact (workspace, 2026-12-01) |

What the profiles change, in one line: as a feature, stage 2 is heavy and the case is valued by the conversion or retention the feature must buy among the eligible Pro base, not the 450 customers; as a partnership, stage 1 reads first whose customer and whose data the rescheduling flow touches, and stage 2 counts only what Slotwise keeps.

## Timing

| Milestone | Date or relative day | Status |
|---|---|---|
| Release day (D0) | None: no build approved | Fact (Claire Martin, 2026-12-01) |
| Gate dates (business case, path, offer, go / no-go, review) | Business case: not set. Review: 12 months after D0. Others: not set | Fact (Léa Dubois, 2026-12-01); `question:r2kd` |
| Date the decision is needed | Not set | Fact (Léa Dubois, 2026-12-01); `question:r2kd` |

Days in the plan are counted from D0 (D-42, D0, D+30). With no release date, they are counted from the next gate date.

## Decision roles

| Decision | Who decides | Who recommends | Who must agree (blocking or consulted) | Status |
|---|---|---|---|---|
| Business case gate (A and B) | Claire Martin, VP Product (withdrawn 2026-12-01, see No longer holds) | PMM: Léa Dubois | Finance owner, consulted (withdrawn 2026-12-01, see No longer holds) | Recorded at init (withdrawn 2026-12-01, see No longer holds) |
| Business case gate (A and B) | Sophie Laurent, CEO, with Marc Petit, CFO; Sophie Laurent has the final word if they disagree | PMM: Léa Dubois | Marc Petit (blocking, overruled only by Sophie Laurent) | Fact (Léa Dubois, 2026-12-01, answers to `question:k4dn`) |
| Study (envelope, end date) and the path gate | Claire Martin, VP Product, product sponsor and roadmap owner | PMM: Léa Dubois | | Fact (Léa Dubois, 2026-12-01); envelope and date not set |
| Offer gate, tier frozen | Claire Martin, VP Product | PMM: Léa Dubois, offer owner | | Fact (Léa Dubois, 2026-12-01) |
| Go / no-go | Karim Benali, Head of Operations | PMM: Léa Dubois | | Fact (Léa Dubois, 2026-12-01, answer to `question:b6gm`) |
| Review gate (12 months after D0) | Product investment committee: Sophie Laurent, Marc Petit, Claire Martin; Sophie Laurent has the final word | PMM: Léa Dubois | Marc Petit, Claire Martin | Fact (Léa Dubois, 2026-12-01, answer to `question:n2vt`) |
| The solution (ready to ship) | PM: not named | | | Not named yet (Léa Dubois, 2026-12-01; `question:s7bm`) |
| Going to market (ready for market) | PMM: Léa Dubois | | | Hypothesis, inferred from her role as Product Marketing lead |
| Price and entitlements (included in Pro, opt-in, no price change) | Revenue owner: not named; flagged, the offer cannot be signed without one | PMM feeds it | | Not named yet (Léa Dubois, 2026-12-01; `question:s7bm`) |
| Who negotiates with the partner | Nadia Roux, legal counsel (data-processing, portability and exit terms) | | Tom Girard (reliability, portability) | Fact (Léa Dubois, 2026-12-01) |
| Certification of the measure | Data: not named | | | Not named yet (Léa Dubois, 2026-12-01; `question:s7bm`) |

The announcement date is set later, inside the window the go opens; with a partner, the two companies set it together.

## Owners

| Item | Owner | Role (decides, recommends, supplies) | Since |
|---|---|---|---|
| Triage verdict and business case gate | Claire Martin (withdrawn 2026-12-01, see No longer holds) | decides | 2026-12-01 |
| Triage verdict, study and path gate | Claire Martin | decides | 2026-12-01 |
| Business case gate | Sophie Laurent (final word), with Marc Petit | decides | 2026-12-01 |
| Offer gate | Claire Martin; Léa Dubois owns the offer | decides; owner of the offer | 2026-12-01 |
| Go / no-go | Karim Benali | decides | 2026-12-01 |
| Review gate | Sophie Laurent (final word in the committee) | decides | 2026-12-01 |
| Deal-outcome test `plan_line:5ycq` | Julien Moreau, Head of Sales, runs it; Léa Dubois designs and reads it | supplies (runs); recommends (reading) | 2026-12-01 |
| Study, its deliverables and the gate recommendation | Léa Dubois | recommends | 2026-12-01 |
| Finance driver estimates (ARR, contribution, integration, support, GTM, forecast, enhancement) | Marc Petit, CFO | supplies | 2026-12-01 |
| Discovery set (interviews, lost-deal notes) | No owner named | supplies | flagged |
| Inputs `plan_line:6rtw`, `plan_line:8bnd`, `plan_line:2pxh`, `plan_line:7gys` | No owner named | supplies | flagged in plan.md |
| SlotLink reliability review `plan_line:r6mc` | Tom Girard | supplies | 2026-12-01 |
| Path gate | Claire Martin | decides | 2026-12-01 |
| Data protection, SlotLink data-processing, portability and exit terms; negotiation with SlotLink | Nadia Roux | supplies; negotiates | 2026-12-01 |
| Reopening trigger of B (A launched, new wins attributable at its first reading) | Claire Martin | watches | 2026-12-01 |
| Offer | Léa Dubois | owns the offer; recommends | 2026-12-01 |

## Gates

Stage of the journey the project is at: 4, offer (path decided 2026-12-01; offer gate ready for decision).

Stage 1 draft, the one-hour draft (`draft.md`): v2, 2026-12-01; "where is it wrong?": no corrections for now (Léa Dubois, for herself and Claire Martin, 2026-12-01).

Stage 1 checkpoint, the problem: **established in part** (2026-12-01, rocket problem; no decider needed). Established: dispatchers of Pro accounts take every visit change as a phone call, frequent in 11 of 16 interviews, with a recent concrete example in 6 accounts (fact, discovery set, one kind of source). First use case: a Pro account whose dispatch team handles large volumes of client appointments, an end client needs to move a visit. Missing: the count of eligible accounts and the volume threshold (`plan_line:6rtw`, `question:d5kx`); any evidence that the capability changes deal outcomes, the only lever of the Finance case (`plan_line:8bnd`, `plan_line:5ycq`); a lighter answer ruled out (`plan_line:2pxh`); the rival's rescheduling (`plan_line:9wja`); the signer and the end client never met. Stage 2 can start on it, but its gate will turn on the deal-outcome evidence.

| Gate | Status | Deliverable | Recommendation | Decision, by whom, date (its identifier) |
|---|---|---|---|---|
| 2. Business case | decided | gate-business-case.md | reshape (A), park (B) | A: pursue, capped and conditional, Sophie Laurent with Marc Petit, 2026-12-01 (decision:w5hn); B: park, same, 2026-12-01 (decision:c9tr) |
| 3. Path (in question: yes; SlotLink) | decided | gate-offer-decision.md | partner | partner, SlotLink, no signature or spend before the reliability, portability, data-processing and exit reviews, Claire Martin, 2026-12-01 (decision:p4tw) |
| 4. Offer, tier frozen | ready for decision | gate-offer-decision.md | included in Pro, opt-in (tier 2) | |
| 5. Go / no-go | not started | gate-go-no-go.md | | |
| 7. Review (12 months after D0) | not started | gate-growth-review.md | | |

Decided before this project: none (it starts at stage 1). The triage verdict is in the register below.

Decision register:

| ID | Also | Gate or kind | Sub-object | Phase | Outcome | By | Date | Recorded |
|---|---|---|---|---|---|---|---|---|
| decision:k3vb | idea:r7sk (card) | triage | all | | study (not a feature build) | Claire Martin, VP Product | 2026-12-01 | here (reported by Léa Dubois) |
| decision:w5hn | | business case | A | | pursue: capped at Finance's named first-year costs (€9,000 integration, €2,000 support, €1,500 launch GTM), nothing more without coming back to the deciders; conditional on validating uptake and attribution, the lost-deal re-read and the qualitative sales test run in parallel and reported at the go / no-go | Sophie Laurent, with Marc Petit | 2026-12-01 | here (reported by Léa Dubois) |
| decision:c9tr | | business case | B | | park | Sophie Laurent, with Marc Petit | 2026-12-01 | here (reported by Léa Dubois) |
| decision:p4tw | | path | A | | partner: SlotLink's portal through its API, schedule rules built in Slotwise, inside the €9,000 envelope; no signature and no spend with SlotLink until Tom Girard has the reliability record and data portability and Nadia Roux has cleared the data-processing and exit terms | Claire Martin | 2026-12-01 | here (reported by Léa Dubois) |

## Working hypotheses

| ID | Hypothesis | Status | Owner | Used by | Last change (date, what) |
|---|---|---|---|---|---|
| hypothesis:a4nc | The eligible base is Pro customers whose dispatch teams handle large volumes of customer appointments, not the 450 customers; their number and the volume threshold are unknown. | Fact for the profile (Léa Dubois, 2026-12-01); count and threshold unknown (`question:t5mh`, `question:d5kx`) | Léa Dubois | problem, case | 2026-12-01, written; profile refined by Léa Dubois |
| hypothesis:p6tc | The capability changes deal outcomes for eligible prospects (the only lever of the Finance case for A). | Hypothesis, no evidence yet, score 1; the controlled test run by Julien Moreau is qualitative by decision of Sophie Laurent and Marc Petit: it can show why prospects choose, not prove a win-rate gain (fact, Léa Dubois, 2026-12-01) | Léa Dubois | case, test `plan_line:5ycq` | 2026-12-01, test set as qualitative |
| hypothesis:b7xp | The real alternative is the status quo: the client phones the dispatcher, who moves the visit by hand. | Fact for today's practice (slotwise-context.md); whether other workarounds exist: unknown | Léa Dubois | problem, compete, case | 2026-12-01, written |
| hypothesis:c2wm | With no price change and an optional capability, all return must come from deals won and customers kept because of it. | Fact for the premises (slotwise-context.md); consequence is reasoning | Léa Dubois | case | 2026-12-01, written |
| hypothesis:d9kr | The 22 lost-deal notes mention "self-service"; now that the scope is rescheduling only, their weight depends on how many mean rescheduling rather than booking, and whether it decided the loss. | Fact that the notes exist (slotwise-context.md); relevance and cause unproven (`question:v7cx`) | Léa Dubois | problem, case | 2026-12-01, written; scope narrowed to rescheduling by Claire Martin |
| hypothesis:f5hz | Finance forecast: 12 incremental full-year-equivalent customers in year one at €1,800 ARR, 70% gross contribution after variable costs including partner API charges; integration €9,000 once; support €2,000 a year; GTM €1,500 in the launch year. Year-one break-even on these drivers is about 10 customers (€12,500 / €1,260). | Fact as team estimates (Marc Petit, CFO, slotwise-context.md); the 12 are Finance's estimate of new wins, with no further basis given (Marc Petit via Léa Dubois, 2026-12-01); break-even is arithmetic on those figures | Marc Petit | case (A) | 2026-12-01, one-off cost confirmed complete (Marc Petit); budget capped at these costs (decision:w5hn); earlier: no low case and no retention figure from Finance (Marc Petit via Léa Dubois); low case set at zero by rule in gate-business-case.md |
| hypothesis:g3qt | Enhancement: €25,000 further development for 3 additional customers a year (€3,780 contribution a year per cohort on the same drivers); cumulative contribution passes €25,000 during year 4 with no churn. | Fact as team estimates (Marc Petit, CFO, slotwise-context.md); arithmetic by rocket on those figures | Marc Petit | case (B) | 2026-12-01, written |
| hypothesis:j8vs | Path: partner with SlotLink through its API; the €9,000 covers the integration and the Slotwise-side schedule rules. | Fact for the option and its cost (Tom Girard, Marc Petit, 2026-12-01); the path itself awaits Claire Martin's decision | Léa Dubois | case, path | 2026-12-01, partner named, cost confirmed |
| hypothesis:n6ye | A competitor offers self-service booking; whether it covers rescheduling is unknown. | Fact for booking (slotwise-context.md); rescheduling unknown | Léa Dubois | compete, case | 2026-12-01, written |
| hypothesis:t4vk | Counterfactual: the current call-based process continues. Best other use of the same integration effort: improving onboarding, with no figures. | Fact (Léa Dubois, 2026-12-01); the two uses cannot be compared without figures | Léa Dubois | case | 2026-12-01, written |
| hypothesis:z8mr | Stop threshold for A: spend capped at €12,500 in year one without a new decision; uptake read at the go / no-go from end-customer answers and the call count, attribution from the CRM re-read and the sales test; thresholds not set. | Fact for the cap and for the evidence chosen (decision:w5hn; Sophie Laurent and Marc Petit via Léa Dubois, 2026-12-01); thresholds open (`question:u3kd`). End clients never met, call count not available | Léa Dubois | path, offer, go / no-go | 2026-12-01, uptake evidence chosen |
| hypothesis:r5bd | Offer: included in Pro, opt-in per account, no price change; for Pro accounts with high-volume dispatch; assisted sales for new accounts, in-product opt-in for existing ones; tier 2. | Opinion, rocket, for Léa Dubois; for Claire Martin's decision | Léa Dubois | offer, readiness | 2026-12-01, written |

## Checkpoints

checkpoint:7hqa · 2026-12-01 · `rocket init slotwise-rescheduling` (batch). Recorded the triage decision `decision:k3vb` (study, not a build, by Claire Martin) and the restated problem she confirmed (rescheduling, not booking in general). Scoped the project as a feature of Pro, candidate path partner, stages 1 to 2, decision at the business case gate per sub-object (A capability, B enhancement, split proposed as hypothesis). Created `PMM.md` (schema 3) with the company facts from slotwise-context.md and this project's line, active. Updated `pmm/ideas.md` (card `idea:r7sk`: requester, confirmation, decision, project link). Hypotheses `hypothesis:a4nc` to `hypothesis:n6ye` written; `hypothesis:d9kr` now weighs more since the scope excludes booking. Study envelope and decision date not set (`question:r2kd`). Next: `rocket audit`, which will use this file, the idea card and slotwise-context.md.

checkpoint:4wfx · 2026-12-01 · Answers from Léa Dubois taken in: business case gate decided jointly by Sophie Laurent (CEO) and Marc Petit (CFO), flagged as no single owner (`question:k4dn`); Claire Martin decides the study and the path; Marc Petit owns the Finance drivers; A and B decided separately; the 12 are new wins with no further basis; stages covered extended to 1 to 7 with a 12-month review; tier proposed at 2. Claire Martin as business case decider withdrawn (see No longer holds). `rocket audit` (batch, scores inferred): market 1, compete 2, buyers 1, invest 2; weakest link market (no eligible base to read the 12 new wins against). Wrote audit-2026-12-01.md and plan.md (full view). New questions `question:k4dn`, `question:e2wr`, `question:s7bm`. Next: `rocket problem`, starting with the one-hour draft (`plan_line:3kfm`).

checkpoint:9mzb · 2026-12-01 · Answers taken in: Sophie Laurent has the final word on the business case gate (`question:k4dn` closed); offer gate Claire Martin with Léa Dubois as offer owner; go / no-go Karim Benali with Léa Dubois (split to confirm, `question:b6gm`); review gate by a committee of three, flagged (`question:n2vt`); Claire Martin accepts one controlled deal-outcome test. `rocket problem` started; draft.md v1 written: weakest link of the chain is "shown in deals, then deals won". Next line: the field work.

checkpoint:2qcy · 2026-12-01 · terrain-read.md v1: eligible base defined in words, not countable; no dated catalyst; sizing left empty, no figure supplied. `hypothesis:a4nc` refined. Next: field read.

checkpoint:5hxe · 2026-12-01 · battlecard.md Part 1 v1: doing nothing (the phone call) ranks first on evidence; the rival's rescheduling unknown; no-decision reads as preference, hypothesis. Next: buying table.

checkpoint:8rkv · 2026-12-01 · buying-table.md v1: dispatcher as champion, signer and end client never met, data protection as possible blocker. `plan_line:5ycq` added with its test card in plan.md; `hypothesis:p6tc` written. Stage 1 checkpoint written: established in part; project stage moved to 2. Next: `rocket case`, which will use the draft, the three stage 1 deliverables, the Finance drivers and, when it comes, the deal-outcome test.

checkpoint:6tdg · 2026-12-01 · Answers taken in: go / no-go Karim Benali, Léa Dubois recommends; review final word Sophie Laurent; Julien Moreau runs the deal test, set as qualitative by Sophie Laurent and Marc Petit, cost not available; no volume threshold, no draft corrections; CRM re-read, Pro count and call sample not available before the gate; no low case or retention figure from Finance; counterfactual and alternative use named. `rocket case`: draft.md v2; gate-business-case.md assembled for Sophie Laurent and Marc Petit, status ready for decision, recommendation A reshape (deal test and CRM re-read first), B park (trigger: A launched and new wins attributable at its first reading). Worth-it test not conclusive: year one clears break-even only in Finance's central case, by about 2 customers, on an assumption scored 1; low case zero by rule. `hypothesis:p6tc` and `hypothesis:f5hz` updated, `hypothesis:t4vk` written. Next: the decision of Sophie Laurent, recorded with `rocket case` once reported.

checkpoint:3bwn · 2026-12-01 · Business case decided by Sophie Laurent with Marc Petit: A pursue, capped at €12,500 for year one, conditional on uptake and attribution reported at the go / no-go (`decision:w5hn`, differs from the recommendation, reshape: risk accepted, the integration spend precedes the deal evidence); B park (`decision:c9tr`). Revision line in gate-business-case.md: one-off cost confirmed complete, horizon year one. Stage moved to 3.

checkpoint:7jpd · 2026-12-01 · `rocket path`: gate-offer-decision.md sections 1 and 2 and investment-line.md (short variant) written. Build ruled out by the cap (Tom Girard); leaning partner SlotLink with an exit written in; gate awaiting inputs: SlotLink reliability, data-processing terms, portability and exit not reviewed. `hypothesis:j8vs` now fact for the option, `hypothesis:z8mr` written. New questions `question:u3kd`, `question:x7jb`. Next: the four reviews, then Claire Martin's path decision, recorded with `rocket path`.

checkpoint:9tcx · 2026-12-01 · Path decided by Claire Martin: partner, SlotLink, schedule rules in Slotwise, inside the €9,000; no signature or spend before Tom Girard's reliability and portability review and Nadia Roux's clearance of data-processing and exit terms (`decision:p4tw`, follows the leaning). Owners: Nadia Roux (data protection, negotiation), Tom Girard (reliability), Claire Martin (B's trigger). Uptake evidence chosen: end-customer answers and the call count, thresholds open. Stage moved to 4.

checkpoint:4kvm · 2026-12-01 · `rocket offer`: positioning-brief.md, messaging-house.md (draft), motion-design.md, pricing-design.md, launch-plan.md (sections 1 and 2) written; gate-offer-decision.md sections 3 to 8 assembled, offer ready for decision: included in Pro, opt-in, no price change, tier proposed for freezing at 2. Flagged: no revenue owner to sign entitlements, no PM to sign the brief; call-count baseline and legal opinion before the build. `hypothesis:r5bd` written, `hypothesis:z8mr` updated. Next: Claire Martin's offer decision, recorded with `rocket offer`.

## Questions for you

Ranked by impact on the decision.

| ID | Question | Why it matters | Default used meanwhile | Command or person that will close it | Answer, by whom, date (the line stays once answered) |
|---|---|---|---|---|---|
| question:c3mw | Léa Dubois, as the requester: does the recommended offer (included in Pro, opt-in, for high-volume accounts) cover the need confirmed at intake, or which gap do you accept? | The offer gate asks the requester to confirm the solution as she confirmed the problem | Not confirmed | Léa Dubois | |
| question:u3kd | Sophie Laurent and Marc Petit: what uptake and attribution results, read at the go / no-go, would stop A? And what does "uptake" mean before launch (the test, a pilot with Pro accounts)? | Their decision made these the condition of A; without thresholds the go / no-go cannot read them, and the €9,000 is spent before them | Indicator proposed (rescheduling named as decisive in the test and the re-read notes); no threshold | Sophie Laurent, Marc Petit | Uptake evidence: end-customer answers and the call count; thresholds not set yet (Sophie Laurent and Marc Petit via Léa Dubois, 2026-12-01); stays open for thresholds |
| question:x7jb | Who reviews SlotLink's data-processing terms and reliability record, and by when? | Either can rule SlotLink out at the path gate | Tom Girard for reliability; data terms with no owner | Claire Martin | Nadia Roux (legal counsel): data protection, data-processing, portability and exit terms, and negotiates with SlotLink; Tom Girard: reliability (Léa Dubois, 2026-12-01) |
| question:a8tf | Sophie Laurent: what would you invest in A (and in the test) on your horizon, and what is that horizon? | The case reads year one by default; the worth-it test has no decider's frame | Year one, Finance's horizon; no envelope | Sophie Laurent, at the gate meeting | Year one, inside the cap of €12,500 (Sophie Laurent via Léa Dubois, 2026-12-01) |
| question:v7cx | Among the 22 lost-deal notes, how many are about rescheduling rather than booking, and in how many was it decisive? | The case of A rests on new wins only; this is the only trace that rescheduling wins deals, and the cheapest evidence that could end the study | Notes treated as weak evidence, cause unproven | Sales owner of those deals; `plan_line:8bnd` | Not available yet (Léa Dubois, 2026-12-01) |
| question:g7pz | Who in Sales runs the deal-outcome test, and what does Marc Petit authorise it to cost? | The test is the only evidence the case's lever can get; with no runner it does not start | Léa Dubois designs it; no runner, no cost | Claire Martin, Marc Petit | Julien Moreau, Head of Sales, runs it; cost not available; Sophie Laurent and Marc Petit set it as qualitative (Léa Dubois, 2026-12-01) |
| question:t5mh | How many of the 450 customers are on Pro, and what share of their dispatcher calls are reschedules? | Sets the eligible base and the denominator the 12 new wins must be read against | Eligible base unknown | Product, Support or product analytics; `plan_line:6rtw` | Not available yet (Léa Dubois, 2026-12-01) |
| question:d5kx | What volume of client appointments makes a dispatch team "large"? | Turns the eligible profile into a count; without it the base cannot be sized | Profile in words only | Léa Dubois with Product | No threshold for now (Léa Dubois, 2026-12-01); stays open |
| question:h6sw | Does Slotwise already send visit confirmations or reminders that could carry a request to change the slot? | A lighter answer could remove most calls without a new feature, and end the study early | Assumed not to exist | Product; `plan_line:2pxh` | Not available yet (Léa Dubois, 2026-12-01); Not checked (Léa Dubois, 2026-12-01); the path was decided without it |
| question:r2kd | What is the study's envelope (people, time, any spend) and the date the business case decision is due? | A study with no end date is a parked idea that costs money; every plan line is due "not set" until then | No envelope, no date | Claire Martin | Not available yet (Léa Dubois, 2026-12-01) |
| question:e2wr | Does the €9,000 integration cover every one-off cost of A, Slotwise's own engineering included, or only the partner integration? | Break-even is about 10 customers against a forecast of 12: a missing cost line can turn the case | Taken as the full one-off cost | Marc Petit; `plan_line:2tnk` | No figure beyond slotwise-context.md (Marc Petit via Léa Dubois, 2026-12-01); stays open; Yes: the €9,000 covers the partner integration and the Slotwise-side work on schedule rules (Marc Petit via Léa Dubois, 2026-12-01) |
| question:p8ec | Whose data is it when a client changes a visit, does it pass through the partner, and what legal basis applies? | Personal data constraint in the business case; can block or reshape the partner path | Personal data profile applied as hypothesis | Data protection owner; `plan_line:7gys` | Not available yet (Léa Dubois, 2026-12-01); Owner: Nadia Roux (2026-12-01); answer pending her review |
| question:w3rc | Léa Dubois and Claire Martin: where is the one-hour draft (draft.md v1) wrong? | Corrects the study's frame before the case is sized | v1 as written | Léa Dubois, Claire Martin | No corrections for now (Léa Dubois, 2026-12-01) |
| question:n2vt | The review gate is decided by a committee of three: who has the final word? | A committee owns nothing when it splits | Committee recorded, flagged | Sophie Laurent | Sophie Laurent has the final word in the committee (Léa Dubois, 2026-12-01) |
| question:b6gm | Go / no-go "by Karim Benali with Léa Dubois": does Karim Benali decide and Léa Dubois recommend? | One decision, one named owner | Karim Benali decides, Léa Dubois recommends | Léa Dubois | Karim Benali decides, Léa Dubois recommends (Léa Dubois, 2026-12-01) |
| question:s7bm | Who decides the offer gate, the go / no-go and the review gate, and who are the PM, the revenue owner and the Data owner for this feature? | The project now covers all stages; a gate with no decider cannot close | Not named; only the business case and path deciders are recorded | Claire Martin | Offer gate: Claire Martin, Léa Dubois offer owner; go / no-go: Karim Benali with Léa Dubois; review: product investment committee (Sophie Laurent, Marc Petit, Claire Martin). PM, revenue owner, Data owner: not named yet (Léa Dubois, 2026-12-01). Stays open for those three |
| question:x3pn | Is the route to market assisted sales, self-serve, or both, and does Sales or the product carry discovery of a Pro feature? | Decides how the feature reaches the eligible base and what GTM spend means | Assisted sales, inferred from CRM notes | Léa Dubois; later `rocket distribute` | Not available yet (Léa Dubois, 2026-12-01) |
| question:z4bj | Is a partner already in discussion, and who would negotiate for Slotwise? | Confidentiality default and the path stage depend on it | Confidentiality: inside the company only; no partner named | Claire Martin | Not available yet (Léa Dubois, 2026-12-01) (partner name); Partner named: SlotLink (Léa Dubois, 2026-12-01); who negotiates still open; Nadia Roux negotiates (Léa Dubois, 2026-12-01) |
| question:k4dn | The business case gate is decided by Sophie Laurent and Marc Petit jointly: who has the final word if they disagree, or for which sub-object? | One decision, one named owner; a pair owns nothing when it splits. Marc Petit also supplies the forecast the gate rests on | Gate file addressed to both, flagged as no single owner | Sophie Laurent | Sophie Laurent has the final word if she and Marc Petit disagree (Léa Dubois, 2026-12-01) |
| question:y9ga | What is the 12-customer forecast based on: new wins, churn avoided, or both, and from which evidence? | The case of A rests on it entirely | | Marc Petit | New wins, Finance's estimate; nothing more on its basis (Léa Dubois, 2026-12-01). Follow-up on the basis: `plan_line:2tnk` |
| question:m3ft | Who is the Finance owner of the driver estimates? | One named owner per input | | Léa Dubois | Marc Petit, CFO (Léa Dubois, 2026-12-01) |
| question:q9ga | Do you agree to decide the post-launch enhancement (B) separately from the capability (A)? | B's payback is much longer than A's | | Claire Martin | Yes, decided separately (Léa Dubois, 2026-12-01) |

## No longer holds

| Date | What is withdrawn | Why | Files annotated |
|---|---|---|---|
| 2026-12-01 | Claire Martin as decider of the business case gate, and Finance as consulted only | Léa Dubois, 2026-12-01: the business case gate is decided jointly by Sophie Laurent (CEO) and Marc Petit (CFO); Claire Martin decides the study and the path. The init reading had over-extended her role as roadmap owner | PROJECT.md (Decision roles, Owners). Not in PMM.md, the audit or the plan |

## To confirm

| Entry | Where (file and section) | Inferred from | Who can confirm |
|---|---|---|---|
| to_confirm:5wcr · Confidentiality "inside the company only" | PROJECT.md, Scope | Default, no source | Claire Martin |
| to_confirm:9pxt · Context profile: partner part of ownership, personal data, B2B2C, assisted sales | PROJECT.md, Scope | slotwise-context.md, nature of the object | Léa Dubois, data protection owner |
| to_confirm:4tgh · Volume threshold of the eligible profile | `hypothesis:a4nc` | Léa Dubois's profile, threshold undefined | Léa Dubois, Product |
| to_confirm:7qmz · Assisted sales route, alternatives ranking unknown | PMM.md, Routes to the customer | CRM lost-deal notes in slotwise-context.md | Léa Dubois |
| to_confirm:c8rw · Tier proposed at 2 | PROJECT.md, Scope; plan.md header | Tiering criteria applied to slotwise-context.md | Claire Martin, at the offer gate |
| to_confirm:f3nh · Léa Dubois decides going to market (ready for market) | PROJECT.md, Decision roles | Her role as Product Marketing lead | Claire Martin |
| to_confirm:h9tk · The four discipline scores (market 1, compete 2, buyers 1, invest 2), all inferred in batch | audit-2026-12-01.md, Scores | slotwise-context.md, idea card, answers of 2026-12-01 | Léa Dubois |
| to_confirm:m7xq · Stage 1 deliverables: signer seat, no-decision as preference, rival layers, why us, announcement | buying-table.md, battlecard.md, draft.md | slotwise-context.md, rocket's reading | Léa Dubois, Sales |
| to_confirm:q3hn · Gate readings and scores; low case at zero; strategic value of closing the gap with the competitor | gate-business-case.md, sections 2 to 6 | Stage 1 deliverables, rules of case.md | Léa Dubois, Marc Petit |
| to_confirm:s4gp · Positioning statement, promise, pillars, route, placement, tier proposed for freezing | positioning-brief.md, messaging-house.md, motion-design.md, pricing-design.md, launch-plan.md | Stage 1 deliverables and decisions, rocket's reading | Claire Martin (offer), Julien Moreau (route) |

## Deliverables index

| Template | Path (and anchor) | Base, for a delta refresh | Status | Last updated | Evidence date it rests on |
|---|---|---|---|---|---|
| audit-report | pmm/slotwise-rescheduling/audit-2026-12-01.md | | archived | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| plan | pmm/slotwise-rescheduling/plan.md | | in progress | 2026-12-01 | audit-2026-12-01.md, answers of 2026-12-01 |
| draft | pmm/slotwise-rescheduling/draft.md | | draft (v2) | 2026-12-01 | idea card, slotwise-context.md, answers of 2026-12-01 |
| terrain-read | pmm/slotwise-rescheduling/terrain-read.md | | draft | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| battlecard (Part 1, field read) | pmm/slotwise-rescheduling/battlecard.md | | draft | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| buying-table | pmm/slotwise-rescheduling/buying-table.md | | draft | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| gate-business-case | pmm/slotwise-rescheduling/gate-business-case.md | | decided | 2026-12-01 | stage 1 deliverables, Finance drivers, answers of 2026-12-01 |
| gate-offer-decision (path, sections 1 and 2; offer, sections 3 to 8) | pmm/slotwise-rescheduling/gate-offer-decision.md | | path decided; offer ready for decision | 2026-12-01 | Tom Girard and Marc Petit's comparison, decision:w5hn, decision:p4tw, offer deliverables |
| investment-line (short variant) | pmm/slotwise-rescheduling/investment-line.md | | draft | 2026-12-01 | Finance drivers, decision:w5hn |
| positioning-brief | pmm/slotwise-rescheduling/positioning-brief.md | | draft | 2026-12-01 | stage 1 deliverables, decision:p4tw |
| messaging-house | pmm/slotwise-rescheduling/messaging-house.md | | draft | 2026-12-01 | positioning-brief.md |
| motion-design | pmm/slotwise-rescheduling/motion-design.md | | draft | 2026-12-01 | Finance drivers, answers of 2026-12-01 |
| pricing-design | pmm/slotwise-rescheduling/pricing-design.md | | draft | 2026-12-01 | decision:w5hn, decision:p4tw |
| launch-plan (sections 1 and 2) | pmm/slotwise-rescheduling/launch-plan.md | | draft, conditional on the offer decision | 2026-12-01 | offer deliverables |
| ideas | pmm/ideas.md#idear7sk-pro-customers-clients-cannot-change-a-visit-without-repeated-calls-to-the-dispatcher | | decided (study) | 2026-12-01 | slotwise-context.md, undated |

Other material found: slotwise-context.md (company context, discovery set summary, Finance driver estimates).
