# Project: slotwise-rescheduling
<!-- rocket:project-schema 5 -->

Written by `rocket init`, read and updated by every command. Every entry carries a status: fact (source), hypothesis (inferred from <source>), opinion (whose).

Language: en · Last updated: 2026-12-01 by rocket problem, for Léa Dubois · Mode: interactive, run without a pause (answers given up front)

Exchange: format 4 · project_id none yet · last export none · last read none (written by `rocket export` and the import; see `reference/exchange.md`)

## Scope

| Field | Content | Status |
|---|---|---|
| Object and one sentence | Feature of the existing Pro plan: the clients of Pro customers can change a visit without repeated calls to the dispatcher. Rescheduling only, not self-service booking in general. | Fact (problem restated and confirmed by Claire Martin, VP Product, relayed by Léa Dubois, 2026-12-01) |
| Candidate path, when not simply to build, and the profiles read | To partner (an integration with a scheduling partner's API). Profiles read: Feature, To partner; context profile "a product held by a partner" for the API part. | Hypothesis, inferred from the Finance drivers in slotwise-context.md (one-off integration cost, partner's ongoing API charges). Settled at the path gate, not covered by this project yet |
| Confidentiality | Inside the company only, while any partner discussion is not public: open inside Slotwise, nothing said outside it about a partner. No partner is named in the files. | Default, no source (objects.md, partnership under negotiation) |
| One decision or several? | Two sub-objects, each decided on its own at the business case gate (fact, Léa Dubois, 2026-12-01, answer to `question:q9ga`). **A**: the rescheduling capability in Pro, for Pro customers and their clients (Finance drivers: integration, support, GTM, 12 incremental customers in year one). **B**: the further enhancement proposed after launch (Finance: €25,000 development, 3 additional customers a year). | Fact for the split (Léa Dubois, 2026-12-01). B is only meaningful if A is pursued (opinion, rocket) |
| Context profile: ownership | Own product (Slotwise), with the rescheduling layer relying on a partner's API (mixed). | Own product: fact (slotwise-context.md). Partner part: hypothesis, inferred from the Finance drivers |
| Context profile: regulated activity | Personal data: the clients' names, addresses and visit slots would be shown to and changed by people who are not Slotwise's customers, and may pass through the partner. | Hypothesis, inferred from the nature of the object; to confirm with the data protection owner (`question:p8ec`) |
| Context profile: revenue | Subscription. The capability is optional within Pro with no price change, so it earns nothing directly: it must pay through deals won and customers kept. | Fact (slotwise-context.md: optional, no pricing change); "must pay through wins and retention" is the consequence |
| Context profile: customer | B2B2C or B2B2B: Slotwise sells to field-service companies, the capability is used by their own clients (households or businesses: unknown). | Hypothesis, inferred from slotwise-context.md |
| Context profile: route | Assisted sales, at least in part. | Hypothesis, inferred from the CRM lost-deal notes (`question:x3pn`) |
| Stages covered, from one to another | From: 1 (problem and market) · To: 7 (review, 12 months after launch) | Fact (Léa Dubois, 2026-12-01). Stages 3 onwards run only if the business case gate says pursue; Claire Martin's approval covers the study only |
| Decision expected at the end | Next: business case gate, per sub-object (pursue, reshape, park or stop). Last: the review gate 12 months after D0 (scale, iterate, pivot, maintain, sunset). | Fact (Léa Dubois, 2026-12-01) |
| Tier | Proposed: 2 · Frozen: not yet (at the offer gate) | Opinion, rocket, 2026-12-01: a visible improvement for an existing plan with no price impact. Tier 1 criteria not met: no price or entitlement change, the partner supplies technology and does not distribute, no free alternative to argue against; and no case clears yet. What would lift it: the case clears and the offer gate makes it a named Pro differentiator sold against the competitor |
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
| Go / no-go | Karim Benali, Head of Operations, "with" Léa Dubois: recorded with Karim Benali as decider and Léa Dubois as recommender, to confirm (`question:b6gm`) | PMM: Léa Dubois | | Fact for the names (Léa Dubois, 2026-12-01); split of roles: hypothesis |
| Review gate (12 months after D0) | Product investment committee: Sophie Laurent, Marc Petit, Claire Martin. Flagged: a committee owns nothing; who has the final word is asked (`question:n2vt`) | PMM: Léa Dubois | | Fact (Léa Dubois, 2026-12-01) |
| The solution (ready to ship) | PM: not named | | | Not named yet (Léa Dubois, 2026-12-01; `question:s7bm`) |
| Going to market (ready for market) | PMM: Léa Dubois | | | Hypothesis, inferred from her role as Product Marketing lead |
| Price and entitlements (place in Pro, no price change today) | Revenue owner: not named | PMM feeds it | | Not named yet (Léa Dubois, 2026-12-01; `question:s7bm`) |
| Who negotiates with the partner | Not named | | | `question:z4bj` |
| Certification of the measure | Data: not named | | | Not named yet (Léa Dubois, 2026-12-01; `question:s7bm`) |

The announcement date is set later, inside the window the go opens; with a partner, the two companies set it together.

## Owners

| Item | Owner | Role (decides, recommends, supplies) | Since |
|---|---|---|---|
| Triage verdict and business case gate | Claire Martin (withdrawn 2026-12-01, see No longer holds) | decides | 2026-12-01 |
| Triage verdict, study and path gate | Claire Martin | decides | 2026-12-01 |
| Business case gate | Sophie Laurent (final word), with Marc Petit | decides | 2026-12-01 |
| Offer gate | Claire Martin; Léa Dubois owns the offer | decides; owner of the offer | 2026-12-01 |
| Go / no-go | Karim Benali, to confirm (`question:b6gm`) | decides | 2026-12-01 |
| Review gate | Committee of three: flagged, no single owner (`question:n2vt`) | decides | 2026-12-01 |
| Deal-outcome test `plan_line:5ycq` | Léa Dubois (design and reading); who runs it in Sales: not named (`question:g7pz`) | recommends | 2026-12-01 |
| Study, its deliverables and the gate recommendation | Léa Dubois | recommends | 2026-12-01 |
| Finance driver estimates (ARR, contribution, integration, support, GTM, forecast, enhancement) | Marc Petit, CFO | supplies | 2026-12-01 |
| Discovery set (interviews, lost-deal notes) | No owner named | supplies | flagged |
| Inputs `plan_line:6rtw`, `plan_line:8bnd`, `plan_line:2pxh`, `plan_line:7gys` | No owner named | supplies | flagged in plan.md |

## Gates

Stage of the journey the project is at: 2, business case (stage 1 checkpoint written 2026-12-01: established in part).

Stage 1 draft, the one-hour draft (`draft.md`): v1, 2026-12-01; "where is it wrong?" not yet asked of Léa Dubois and Claire Martin (`question:w3rc`).

Stage 1 checkpoint, the problem: **established in part** (2026-12-01, rocket problem; no decider needed). Established: dispatchers of Pro accounts take every visit change as a phone call, frequent in 11 of 16 interviews, with a recent concrete example in 6 accounts (fact, discovery set, one kind of source). First use case: a Pro account whose dispatch team handles large volumes of client appointments, an end client needs to move a visit. Missing: the count of eligible accounts and the volume threshold (`plan_line:6rtw`, `question:d5kx`); any evidence that the capability changes deal outcomes, the only lever of the Finance case (`plan_line:8bnd`, `plan_line:5ycq`); a lighter answer ruled out (`plan_line:2pxh`); the rival's rescheduling (`plan_line:9wja`); the signer and the end client never met. Stage 2 can start on it, but its gate will turn on the deal-outcome evidence.

| Gate | Status | Deliverable | Recommendation | Decision, by whom, date (its identifier) |
|---|---|---|---|---|
| 2. Business case | not started | gate-business-case.md | | |
| 3. Path (in question: yes; candidate partner) | not started | gate-offer-decision.md | | |
| 4. Offer, tier frozen | not started | gate-offer-decision.md | | |
| 5. Go / no-go | not started | gate-go-no-go.md | | |
| 7. Review (12 months after D0) | not started | gate-growth-review.md | | |

Decided before this project: none (it starts at stage 1). The triage verdict is in the register below.

Decision register:

| ID | Also | Gate or kind | Sub-object | Phase | Outcome | By | Date | Recorded |
|---|---|---|---|---|---|---|---|---|
| decision:k3vb | idea:r7sk (card) | triage | all | | study (not a feature build) | Claire Martin, VP Product | 2026-12-01 | here (reported by Léa Dubois) |

## Working hypotheses

| ID | Hypothesis | Status | Owner | Used by | Last change (date, what) |
|---|---|---|---|---|---|
| hypothesis:a4nc | The eligible base is Pro customers whose dispatch teams handle large volumes of customer appointments, not the 450 customers; their number and the volume threshold are unknown. | Fact for the profile (Léa Dubois, 2026-12-01); count and threshold unknown (`question:t5mh`, `question:d5kx`) | Léa Dubois | problem, case | 2026-12-01, written; profile refined by Léa Dubois |
| hypothesis:p6tc | The capability changes deal outcomes for eligible prospects (the only lever of the Finance case for A). | Hypothesis, no evidence yet; to be read by the deal-outcome test accepted by Claire Martin (fact, Léa Dubois, 2026-12-01) | Léa Dubois | case, test `plan_line:5ycq` | 2026-12-01, written |
| hypothesis:b7xp | The real alternative is the status quo: the client phones the dispatcher, who moves the visit by hand. | Fact for today's practice (slotwise-context.md); whether other workarounds exist: unknown | Léa Dubois | problem, compete, case | 2026-12-01, written |
| hypothesis:c2wm | With no price change and an optional capability, all return must come from deals won and customers kept because of it. | Fact for the premises (slotwise-context.md); consequence is reasoning | Léa Dubois | case | 2026-12-01, written |
| hypothesis:d9kr | The 22 lost-deal notes mention "self-service"; now that the scope is rescheduling only, their weight depends on how many mean rescheduling rather than booking, and whether it decided the loss. | Fact that the notes exist (slotwise-context.md); relevance and cause unproven (`question:v7cx`) | Léa Dubois | problem, case | 2026-12-01, written; scope narrowed to rescheduling by Claire Martin |
| hypothesis:f5hz | Finance forecast: 12 incremental full-year-equivalent customers in year one at €1,800 ARR, 70% gross contribution after variable costs including partner API charges; integration €9,000 once; support €2,000 a year; GTM €1,500 in the launch year. Year-one break-even on these drivers is about 10 customers (€12,500 / €1,260). | Fact as team estimates (Marc Petit, CFO, slotwise-context.md); the 12 are Finance's estimate of new wins, with no further basis given (Marc Petit via Léa Dubois, 2026-12-01); break-even is arithmetic on those figures | Marc Petit | case (A) | 2026-12-01, owner named; basis answered: new wins only |
| hypothesis:g3qt | Enhancement: €25,000 further development for 3 additional customers a year (€3,780 contribution a year per cohort on the same drivers); cumulative contribution passes €25,000 during year 4 with no churn. | Fact as team estimates (Marc Petit, CFO, slotwise-context.md); arithmetic by rocket on those figures | Marc Petit | case (B) | 2026-12-01, written |
| hypothesis:j8vs | Candidate path: partner, through an integration with a scheduling partner's API. | Hypothesis, inferred from the Finance drivers | Léa Dubois | case (cost), later path | 2026-12-01, written |
| hypothesis:n6ye | A competitor offers self-service booking; whether it covers rescheduling is unknown. | Fact for booking (slotwise-context.md); rescheduling unknown | Léa Dubois | compete, case | 2026-12-01, written |

## Checkpoints

checkpoint:7hqa · 2026-12-01 · `rocket init slotwise-rescheduling` (batch). Recorded the triage decision `decision:k3vb` (study, not a build, by Claire Martin) and the restated problem she confirmed (rescheduling, not booking in general). Scoped the project as a feature of Pro, candidate path partner, stages 1 to 2, decision at the business case gate per sub-object (A capability, B enhancement, split proposed as hypothesis). Created `PMM.md` (schema 3) with the company facts from slotwise-context.md and this project's line, active. Updated `pmm/ideas.md` (card `idea:r7sk`: requester, confirmation, decision, project link). Hypotheses `hypothesis:a4nc` to `hypothesis:n6ye` written; `hypothesis:d9kr` now weighs more since the scope excludes booking. Study envelope and decision date not set (`question:r2kd`). Next: `rocket audit`, which will use this file, the idea card and slotwise-context.md.

checkpoint:4wfx · 2026-12-01 · Answers from Léa Dubois taken in: business case gate decided jointly by Sophie Laurent (CEO) and Marc Petit (CFO), flagged as no single owner (`question:k4dn`); Claire Martin decides the study and the path; Marc Petit owns the Finance drivers; A and B decided separately; the 12 are new wins with no further basis; stages covered extended to 1 to 7 with a 12-month review; tier proposed at 2. Claire Martin as business case decider withdrawn (see No longer holds). `rocket audit` (batch, scores inferred): market 1, compete 2, buyers 1, invest 2; weakest link market (no eligible base to read the 12 new wins against). Wrote audit-2026-12-01.md and plan.md (full view). New questions `question:k4dn`, `question:e2wr`, `question:s7bm`. Next: `rocket problem`, starting with the one-hour draft (`plan_line:3kfm`).

checkpoint:9mzb · 2026-12-01 · Answers taken in: Sophie Laurent has the final word on the business case gate (`question:k4dn` closed); offer gate Claire Martin with Léa Dubois as offer owner; go / no-go Karim Benali with Léa Dubois (split to confirm, `question:b6gm`); review gate by a committee of three, flagged (`question:n2vt`); Claire Martin accepts one controlled deal-outcome test. `rocket problem` started; draft.md v1 written: weakest link of the chain is "shown in deals, then deals won". Next line: the field work.

checkpoint:2qcy · 2026-12-01 · terrain-read.md v1: eligible base defined in words, not countable; no dated catalyst; sizing left empty, no figure supplied. `hypothesis:a4nc` refined. Next: field read.

checkpoint:5hxe · 2026-12-01 · battlecard.md Part 1 v1: doing nothing (the phone call) ranks first on evidence; the rival's rescheduling unknown; no-decision reads as preference, hypothesis. Next: buying table.

checkpoint:8rkv · 2026-12-01 · buying-table.md v1: dispatcher as champion, signer and end client never met, data protection as possible blocker. `plan_line:5ycq` added with its test card in plan.md; `hypothesis:p6tc` written. Stage 1 checkpoint written: established in part; project stage moved to 2. Next: `rocket case`, which will use the draft, the three stage 1 deliverables, the Finance drivers and, when it comes, the deal-outcome test.

## Questions for you

Ranked by impact on the decision.

| ID | Question | Why it matters | Default used meanwhile | Command or person that will close it | Answer, by whom, date (the line stays once answered) |
|---|---|---|---|---|---|
| question:v7cx | Among the 22 lost-deal notes, how many are about rescheduling rather than booking, and in how many was it decisive? | The case of A rests on new wins only; this is the only trace that rescheduling wins deals, and the cheapest evidence that could end the study | Notes treated as weak evidence, cause unproven | Sales owner of those deals; `plan_line:8bnd` | Not available yet (Léa Dubois, 2026-12-01) |
| question:g7pz | Who in Sales runs the deal-outcome test, and what does Marc Petit authorise it to cost? | The test is the only evidence the case's lever can get; with no runner it does not start | Léa Dubois designs it; no runner, no cost | Claire Martin, Marc Petit | |
| question:t5mh | How many of the 450 customers are on Pro, and what share of their dispatcher calls are reschedules? | Sets the eligible base and the denominator the 12 new wins must be read against | Eligible base unknown | Product, Support or product analytics; `plan_line:6rtw` | Not available yet (Léa Dubois, 2026-12-01) |
| question:d5kx | What volume of client appointments makes a dispatch team "large"? | Turns the eligible profile into a count; without it the base cannot be sized | Profile in words only | Léa Dubois with Product | |
| question:h6sw | Does Slotwise already send visit confirmations or reminders that could carry a request to change the slot? | A lighter answer could remove most calls without a new feature, and end the study early | Assumed not to exist | Product; `plan_line:2pxh` | Not available yet (Léa Dubois, 2026-12-01) |
| question:r2kd | What is the study's envelope (people, time, any spend) and the date the business case decision is due? | A study with no end date is a parked idea that costs money; every plan line is due "not set" until then | No envelope, no date | Claire Martin | Not available yet (Léa Dubois, 2026-12-01) |
| question:e2wr | Does the €9,000 integration cover every one-off cost of A, Slotwise's own engineering included, or only the partner integration? | Break-even is about 10 customers against a forecast of 12: a missing cost line can turn the case | Taken as the full one-off cost | Marc Petit; `plan_line:2tnk` | |
| question:p8ec | Whose data is it when a client changes a visit, does it pass through the partner, and what legal basis applies? | Personal data constraint in the business case; can block or reshape the partner path | Personal data profile applied as hypothesis | Data protection owner; `plan_line:7gys` | Not available yet (Léa Dubois, 2026-12-01) |
| question:w3rc | Léa Dubois and Claire Martin: where is the one-hour draft (draft.md v1) wrong? | Corrects the study's frame before the case is sized | v1 as written | Léa Dubois, Claire Martin | |
| question:n2vt | The review gate is decided by a committee of three: who has the final word? | A committee owns nothing when it splits | Committee recorded, flagged | Sophie Laurent | |
| question:b6gm | Go / no-go "by Karim Benali with Léa Dubois": does Karim Benali decide and Léa Dubois recommend? | One decision, one named owner | Karim Benali decides, Léa Dubois recommends | Léa Dubois | |
| question:s7bm | Who decides the offer gate, the go / no-go and the review gate, and who are the PM, the revenue owner and the Data owner for this feature? | The project now covers all stages; a gate with no decider cannot close | Not named; only the business case and path deciders are recorded | Claire Martin | Offer gate: Claire Martin, Léa Dubois offer owner; go / no-go: Karim Benali with Léa Dubois; review: product investment committee (Sophie Laurent, Marc Petit, Claire Martin). PM, revenue owner, Data owner: not named yet (Léa Dubois, 2026-12-01). Stays open for those three |
| question:x3pn | Is the route to market assisted sales, self-serve, or both, and does Sales or the product carry discovery of a Pro feature? | Decides how the feature reaches the eligible base and what GTM spend means | Assisted sales, inferred from CRM notes | Léa Dubois; later `rocket distribute` | Not available yet (Léa Dubois, 2026-12-01) |
| question:z4bj | Is a partner already in discussion, and who would negotiate for Slotwise? | Confidentiality default and the path stage depend on it | Confidentiality: inside the company only; no partner named | Claire Martin | Not available yet (Léa Dubois, 2026-12-01) (partner name) |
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
| to_confirm:2hkm · Candidate path partner | PROJECT.md, Scope; `hypothesis:j8vs`; pmm/ideas.md card | Finance drivers in slotwise-context.md | Claire Martin, Marc Petit |
| to_confirm:5wcr · Confidentiality "inside the company only" | PROJECT.md, Scope | Default, no source | Claire Martin |
| to_confirm:9pxt · Context profile: partner part of ownership, personal data, B2B2C, assisted sales | PROJECT.md, Scope | slotwise-context.md, nature of the object | Léa Dubois, data protection owner |
| to_confirm:4tgh · Volume threshold of the eligible profile | `hypothesis:a4nc` | Léa Dubois's profile, threshold undefined | Léa Dubois, Product |
| to_confirm:7qmz · Assisted sales route, alternatives ranking unknown | PMM.md, Routes to the customer | CRM lost-deal notes in slotwise-context.md | Léa Dubois |
| to_confirm:c8rw · Tier proposed at 2 | PROJECT.md, Scope; plan.md header | Tiering criteria applied to slotwise-context.md | Claire Martin, at the offer gate |
| to_confirm:f3nh · Léa Dubois decides going to market (ready for market) | PROJECT.md, Decision roles | Her role as Product Marketing lead | Claire Martin |
| to_confirm:h9tk · The four discipline scores (market 1, compete 2, buyers 1, invest 2), all inferred in batch | audit-2026-12-01.md, Scores | slotwise-context.md, idea card, answers of 2026-12-01 | Léa Dubois |
| to_confirm:j2wd · Go / no-go: Karim Benali decides, Léa Dubois recommends | PROJECT.md, Decision roles | Answer "Karim Benali with me" | Léa Dubois |
| to_confirm:m7xq · Stage 1 deliverables: signer seat, no-decision as preference, rival layers, why us, announcement | buying-table.md, battlecard.md, draft.md | slotwise-context.md, rocket's reading | Léa Dubois, Sales |

## Deliverables index

| Template | Path (and anchor) | Base, for a delta refresh | Status | Last updated | Evidence date it rests on |
|---|---|---|---|---|---|
| audit-report | pmm/slotwise-rescheduling/audit-2026-12-01.md | | archived | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| plan | pmm/slotwise-rescheduling/plan.md | | in progress | 2026-12-01 | audit-2026-12-01.md, answers of 2026-12-01 |
| draft | pmm/slotwise-rescheduling/draft.md | | draft (v1) | 2026-12-01 | idea card, slotwise-context.md |
| terrain-read | pmm/slotwise-rescheduling/terrain-read.md | | draft | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| battlecard (Part 1, field read) | pmm/slotwise-rescheduling/battlecard.md | | draft | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| buying-table | pmm/slotwise-rescheduling/buying-table.md | | draft | 2026-12-01 | slotwise-context.md, answers of 2026-12-01 |
| ideas | pmm/ideas.md#idear7sk-pro-customers-clients-cannot-change-a-visit-without-repeated-calls-to-the-dispatcher | | decided (study) | 2026-12-01 | slotwise-context.md, undated |

Other material found: slotwise-context.md (company context, discovery set summary, Finance driver estimates).
