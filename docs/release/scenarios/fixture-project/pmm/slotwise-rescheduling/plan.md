# Plan: slotwise-rescheduling
<!-- rocket:template plan -->

Written by `rocket audit`, updated by every command that produces, refreshes or closes a line. One line per deliverable the decision needs. Framing lines are produced by the skill; asset lines are support deliverables the skill can draft on request, which the responsible team reviews and approves; listing one never means drafting it.

Next gate: business case, date not set (`question:r2kd`) · Decider: Sophie Laurent (CEO) with Marc Petit (CFO); Sophie Laurent has the final word · D0: none · Tier: proposed, 2

## Lines with no owner

These are the lines that make projects fail. Settle each one before its due day.

- `plan_line:6rtw`: Pro customer count and reschedule call volume (Product or Support).
- `plan_line:8bnd`: re-read of the 22 lost-deal notes (Sales).
- `plan_line:2pxh`: existing confirmations or reminders (Product).
- `plan_line:7gys`: personal data and legal basis (data protection).
- `plan_line:5ycq`: deal-outcome test; Léa Dubois designs and reads it, but who runs it in Sales is not named (`question:g7pz`).
- `G-GO`: Karim Benali decides "with" Léa Dubois; who has the final word is to confirm (`question:b6gm`).
- `G-REVIEW`: decided by a committee of three; a committee owns nothing until one person has the final word (`question:n2vt`).
- PM, revenue owner and Data owner: not named (`question:s7bm`).

## Lines

Full view. No D0 and no gate date: every line before the business case gate is P0 and due "not set" until `question:r2kd` is answered. Lines serving later gates are listed by their gate line only; they will be added when their stage starts.

| ID | Stage and discipline | Type | Deliverable and what it is for | Serves gate | Priority | Due | PMM role | Actors | Owner | Status | Current state | File |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| plan_line:3kfm | 1 · problem | Framing: analysis | One-hour draft: what the study looks at, from the triage card; shown to Léa Dubois and Claire Martin with "where is it wrong?" | business_case | P0 | not set | owner and autonomous | Claire Martin (reads) | Léa Dubois | partial | v1 written 2026-12-01; "where is it wrong?" not asked yet (`question:w3rc`) | draft.md |
| plan_line:6rtw | 1 · market | Input | Count of Pro customers and reschedule calls per account over a stated period; sets the eligible base and the frequency | business_case | P0 | not set | supplies the material | Product, Support, product analytics | no owner | to do | Not available yet (Léa Dubois, 2026-12-01); `question:t5mh` | |
| plan_line:5ycq | 2 · invest | Input: test | Controlled deal-outcome test accepted by Claire Martin (Léa Dubois, 2026-12-01): does the capability change deal outcomes? Card below. Reads condition 5b of the draft, the weakest link | business_case | P0 | not set | owner with support | Sales (runs it), Marc Petit (sets the smallest difference that matters, the test's cost) | Léa Dubois | to do | Accepted, not designed with Sales; owner in Sales `question:g7pz` | plan.md#test-card-plan_line5ycq |
| plan_line:8bnd | 1 · compete | Input | Re-read of the 22 lost-deal notes: rescheduling or booking, and was it decisive; cheapest evidence that could end the study early. Goes before the market sizing because it decides whether the forecast's lever exists | business_case | P0 | not set | supplies the material | Sales owners of the deals | no owner | to do | Not available yet; `question:v7cx` | |
| plan_line:2pxh | 1 · problem | Input | Do current confirmations or reminders exist that could carry a change request? A lighter answer could end the study | business_case | P0 | not set | supplies the material | Product | no owner | to do | Not available yet; `question:h6sw` | |
| plan_line:5mcv | 1 · market | Framing: analysis | Terrain Read: eligible Pro base, why now, where the margin sits, share of deals where rescheduling plays | business_case | P0 | not set | owner and autonomous | Product, Finance | Léa Dubois | partial | v1 2026-12-01: base not countable until `plan_line:6rtw` | terrain-read.md |
| plan_line:9wja | 1 · compete | Framing: analysis | The field ranked: phoning the dispatcher, the competitor with self-service booking (does it reschedule?), other workarounds; what lost buyers say | business_case | P0 | not set | owner and autonomous | Sales | Léa Dubois | partial | Part 1 v1 2026-12-01: rival's rescheduling unknown, notes not re-read | battlecard.md |
| plan_line:4dzq | 1 · buyers | Framing: analysis | Buying Table: who signs (owner), who suffers (dispatcher), who uses (end client), who can block (data protection, partner) | business_case | P0 | not set | owner and autonomous | Sales, Customer success | Léa Dubois | partial | v1 2026-12-01: signer and end client not met | buying-table.md |
| plan_line:7gys | 2 · market | Input | Whose data it is when an end client changes a visit, whether it passes through the partner, legal basis | business_case | P0 | not set | supplies the material | Legal, data protection | no owner | to do | Not available yet; `question:p8ec` | |
| plan_line:2tnk | 2 · invest | Input | Basis of the 12 new wins (deals, segment, period) and whether the €9,000 covers all one-off cost, Slotwise's own engineering included | business_case | P0 | not set | supplies the material | Finance | Marc Petit | to do | Forecast basis: "Finance's estimate of new wins, nothing more" (Marc Petit via Léa Dubois, 2026-12-01); `question:e2wr` | |
| plan_line:8hfr | 2 · invest | Framing: decision | Investment line for A and for B separately: low, central, high; counterfactual; stop threshold; co-investor | business_case | P0 | not set | owner and autonomous | Marc Petit (drivers) | Léa Dubois | to do | Score 2 | investment-line.md |
| G-CASE | 2 · gate | Framing: decision | Preliminary business case, per sub-object: pursue, reshape, park or stop | business_case | P0 | not set | recommends | Marc Petit | Sophie Laurent (final word) | not started | | gate-business-case.md |
| G-PATH | 3 · gate | Framing: decision | Path: nothing new, build, buy, partner or a mix; partner is the candidate | path | P3 | not set | recommends | | Claire Martin | not started | Waits for G-CASE | gate-offer-decision.md |
| G-OFFER | 4 · gate | Framing: decision | Offer, tier frozen: place in Pro, promise, route | offer | P3 | not set | owner with support | | Claire Martin | not started | Waits for G-PATH; Léa Dubois is offer owner | gate-offer-decision.md |
| G-GO | 5 · gate | Framing: decision | Go / no-go | go_no_go | P3 | not set | recommends | Léa Dubois | Karim Benali, to confirm (`question:b6gm`) | not started | Waits for G-OFFER | gate-go-no-go.md |
| G-REVIEW | 7 · gate | Framing: decision | 12-month review: scale, iterate, pivot, maintain, sunset | review | P3 | D+12 months (Léa Dubois, 2026-12-01) | recommends | Sophie Laurent, Marc Petit, Claire Martin (committee) | no owner (`question:n2vt`) | not started | Waits for D0 | gate-growth-review.md |

## Test card: plan_line:5ycq

Controlled deal-outcome test, accepted by Claire Martin (fact, Léa Dubois, 2026-12-01). Design to be agreed with Sales and Marc Petit before it starts; every figure below comes from them, none from rocket (`reference/experiments.md`).

1. **Decision at stake and hypothesis that can fail.** Business case gate, sub-object A. For prospects matching the eligible profile (field-service companies whose dispatch teams handle large volumes of client appointments), presenting self-service rescheduling should raise the share of qualified deals won by Slotwise, because it removes the dispatcher calls those buyers carry today. Refuted if deals with and without the capability presented close at the same rate, or if buyers value it but it changes no choice.
2. **The comparison.** Qualified deals in the eligible profile, split into two groups: the capability presented (as a dated roadmap item, with no promise of delivery) and not presented. The unit is the deal; assignment by a rule fixed before the start (for example alternate deals, or by seller or region), not by the seller's choice, or the best deals get the pitch. Leak risks: sellers using it in the other group, prospects who already know the competitor's booking. Baseline: win rate of comparable deals in a past period, from the CRM.
3. **One primary indicator.** Win rate of qualified eligible deals: deals won over deals qualified in the window, counted from qualification, read when every deal has closed or passed a maturity date the team sets. Smallest difference that would change the decision: set by Marc Petit and Sophie Laurent before the start; the case breaks even at about 10 new wins in year one (`hypothesis:f5hz`), which is what that difference must be read against. Guardrails: discount conceded, cycle length, deals lost to no decision, and any promise sellers make beyond the approved wording.
4. **Size and end, decided before the data.** Set by the team from the eligible deal flow over the window it can afford: if that flow cannot detect the smallest difference set in point 3, the test can show why buyers choose, not prove a gain, and the gate will read it that way. Stop rule and window: set by the team.
5. **The measure checked before launch.** The CRM must tag each deal's group, the eligibility criteria and the reason won or lost, in a field, not in free notes. Presenting a capability that does not exist needs an approved wording (Legal and Sales), so no prospect is sold something undelivered.
6. **The money.** Cost of the test (seller time, any prototype or demo) and the threshold authorised: from Marc Petit. Not estimated by rocket.

Reading: the comparison as run, denominators, effect and its uncertainty, guardrails, limits; then one choice for Sophie Laurent at the business case gate.

## Changes

| Date | What changed | Evidence behind it |
|---|---|---|
| 2026-12-01 | Plan written by the first audit | audit-2026-12-01.md |
| 2026-12-01 | `rocket problem`: draft, terrain read, field read, buying table at v1; `plan_line:5ycq` added (deal-outcome test accepted by Claire Martin); gate deciders updated; G-CASE owner Sophie Laurent | Answers of Léa Dubois, 2026-12-01 |
