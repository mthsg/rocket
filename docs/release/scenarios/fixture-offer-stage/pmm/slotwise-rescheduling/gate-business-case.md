# Preliminary business case: self-service rescheduling in Pro
<!-- rocket:template gate-business-case -->

Project: slotwise-rescheduling · Decider: Sophie Laurent (CEO), with Marc Petit (CFO); Sophie Laurent has the final word · Decision asked for by: the gate meeting, date not set (`question:r2kd`) · Status: decided · Conditional on: none

## 1. For the decider

The object: an optional capability in the existing Pro plan, with no price change, letting the clients of Pro accounts move a booked visit without calling the account's dispatcher (rescheduling only, not self-service booking). Two sub-objects, decided separately: **A**, the capability; **B**, a further enhancement after launch. The decision asked: pursue, reshape, park or stop, for each.

| Sub-object | Recommendation, opinion (rocket, for Léa Dubois) | The reason, in one line | What would change it |
|---|---|---|---|
| A, the capability | **reshape**: run the controlled deal test first, plus the CRM re-read, then come back to this gate | The case pays only through new wins (Finance: 12 in year one, break-even about 10), and nothing yet shows that the capability changes a single deal; that can be learnt before any offer or build is designed | The re-read notes or the test showing prospects choose or reject Slotwise because of rescheduling (toward pursue); or the test showing they value it but it changes no choice, or "self-service" in the notes meaning booking (toward stop or park) |
| B, the enhancement | **park** | It only makes sense once A exists, and on Finance's own drivers it pays back during year 4 at best, on new wins that are just as unproven | Trigger: A launched and its first reading showing new wins attributable to it; watched by Léa Dubois |
| Whole | **reshape** (A first; B parked behind it) | The pain is real for existing customers; the money lever the case counts on is untested | As for A |

- **The announcement test** (draft.md, line 4): "Your clients can now move their own visit to a slot that works for your team, without calling your dispatcher. Your dispatchers stop spending their day on the phone moving appointments." For Pro accounts that handle many client appointments. It can be written plainly: the problem is clear enough to size (opinion, rocket).
- **Questions the functions will ask:**
  - Finance: is there a low case? None from Finance (Marc Petit, 2026-12-01); this file sets the low case at zero new wins, by rule. Is €9,000 the whole one-off cost, Slotwise's own engineering included? Open, `question:e2wr`, Marc Petit.
  - Sales: can a capability not yet built be presented in deals? Only with wording approved by Legal and Sales; Julien Moreau runs the test.
  - Legal and data protection: whose data is it when an end client moves a visit, and does it pass through the partner? Open, `question:p8ec`, owner not named.
  - Operations and support: is €2,000 a year enough to support it? Given by Marc Petit; Karim Benali can confirm.
  - Product: does an existing reminder or confirmation already carry a change request? Open, `question:h6sw`.
- **For decision:** A reshape (test first); B park.
- **What a reshape authorises:** the deal test run by Julien Moreau and the CRM re-read; not the path, the offer or a build. Its cost: not available (Léa Dubois, 2026-12-01); to be authorised by Marc Petit. What Sophie Laurent would invest in A on her horizon: not asked yet (`question:a8tf`).
- **Missing inputs:** none blocks this recommendation. The eligible count, the CRM re-read and a call sample are not available before the meeting (Léa Dubois, 2026-12-01); they are part of what the case must show when it comes back.
- **Reshape, what the case must show when it comes back:**
  1. From the deal test (qualitative, as Sophie Laurent and Marc Petit set it): among eligible prospects, why they react as they do, and whether rescheduling is named as a reason to choose Slotwise or the competitor. Indicator: the share of eligible prospects in the test who name it as decisive, with their words. Threshold that would justify pursuing: set by Sophie Laurent and Marc Petit before the test starts. Date: not set.
  2. From the CRM re-read: how many of the 22 notes concern rescheduling, not booking, and in how many it decided the loss.
  3. A count of eligible Pro accounts, once "large volume" is defined (`question:d5kx`).
  The test cannot prove a win-rate gain, by design; the gate will read it as evidence of why buyers choose, and Finance's 12 will remain an estimate until deals are won.
- **Top risks:** (1) the case's only lever is untested and its central case clears break-even by about 2 customers; (2) the one-off cost may be incomplete (`question:e2wr`), and €2,620 of year-one margin absorbs very little; (3) the end clients' personal data through a partner is unread.
- **Decider and date asked:** Sophie Laurent, with Marc Petit; at the gate meeting, date not set.

## 2. Go or no-go conditions

| Condition | A: reading, score | B: reading, score | What would settle it |
|---|---|---|---|
| The market is there | partly met, 1: need shown, eligible base not counted, "why now" rests on unread notes | partly met, 1: same base | `plan_line:6rtw`, `plan_line:8bnd` |
| It is worth it | not conclusive, 1: clears in the central case on Finance's drivers by about 2 customers; does not clear in the low case; the central rests on an assumption scored 1; one-off cost possibly incomplete | not conclusive, 1: pays back during year 4 in the central case with no churn; does not in the low case | The deal test; `question:e2wr` |
| It fits the target customers | partly met, 1: the dispatcher's pain is shown; the signer and the end client never met | partly met, 1: as A | The deal test, which meets signers |
| Constraints are compatible | unknown, 1: personal data and partner terms unread | unknown, 1 | `question:p8ec`, `question:z4bj` |
| The risks are known and acceptable | unknown, 1: dependency on the partner and the rival's reaction unread | unknown, 1 | Path stage; `plan_line:9wja` |

## 3. The market is there

| Item | Reading | Evidence and score |
|---|---|---|
| Eligible base | Pro accounts whose dispatch teams handle large volumes of client appointments; count and threshold unknown | Fact for the profile (Léa Dubois, 2026-12-01); count not available before the gate. Score 1 |
| The need and its intensity | Every move is a phone call to a dispatcher; frequent in 11 of 16 interviews; a recent concrete example in 6 accounts. Intensity on purchase or churn not shown | Fact (discovery set summary, one kind of source, transcripts not seen). Score 2 |
| Proof of value or willingness to pay | None. No price change, so value must show as deals won or customers kept; neither is evidenced | Score 0 (not in the condition's score) |
| Why now | Accumulated demand: 22 lost-deal notes mention "self-service", possibly booking, cause not shown; a competitor offers self-service booking, undated | Fact that both exist (slotwise-context.md); relevance unproven. Score 1 |

## 4. It is worth it

Horizon: not given by the decider. Read on year one, the horizon Finance's drivers show; for another horizon, the formulas below hold year by year.

| Sub-object | Lever | Formula and assumptions | Low | Central | High | Status and source |
|---|---|---|---|---|---|---|
| A | Acquisition | new Pro customers won because of it × €1,800 ARR × 70% contribution = n × €1,260 a year | 0 customers, €0 | 12 customers, €15,120 | not computable: all eligible deals a year, a count nobody has | Central: Finance's estimate of new wins, no basis given (Marc Petit, 2026-12-01). Low: no history to set a rate, so none, by rule. Score 1 |
| A | Retention | Pro customers kept who would have left × €1,260 a year (if their ARR matches) | | | | Not counted: no retention figure from Finance (Marc Petit, 2026-12-01). Unit value: €1,260 a year per Pro customer kept, if ARR matches; hypothesis |
| A | Cost to serve | None for Slotwise: the dispatch time saved is the customer's | | | | Opinion, rocket |
| A | Cannibalisation | None: included, no price change | | | | Fact (slotwise-context.md) |
| A | **Revenue potential, year one, contribution** | | **€0** | **€15,120** | not computable | Order of magnitude on Finance's drivers |
| B | Acquisition | 3 more customers a year × €1,260 = €3,780 a year per cohort | €0 | €3,780 year one; cumulative €22,680 after three years, with no churn | not computable | Finance's estimate (Marc Petit); score 1 |

Against what would happen anyway:

| Counterfactual | What happens without the object | Status and source |
|---|---|---|
| Doing nothing | The current call-based process continues: no cost, no new wins from it; deals currently lost to "self-service", if any are about rescheduling, keep being lost | Fact for the process (Léa Dubois, 2026-12-01); deals lost: unknown |
| The best other use of the same means | The same integration effort spent on improving onboarding | Fact that the team names it (Léa Dubois, 2026-12-01); no figures, so the two cannot be compared |

| Sub-object | Cost given by the team | Source | Break-even ceiling | Decider's willingness to invest | Worth-it test |
|---|---|---|---|---|---|
| A | Year one: €9,000 integration once + €2,000 support + €1,500 GTM = €12,500; from year two, €2,000 a year. Completeness of the one-off cost open (`question:e2wr`). Opportunity cost: onboarding, unquantified | Marc Petit, slotwise-context.md | The central case pays for at most €15,120 in year one, net of the partner's API charges (already in the 70%): €2,620 above the costs given. Break-even at about 10 new customers | Not asked (`question:a8tf`) | **not conclusive**: clears only in the central case, which rests on an untested assumption, by about 2 customers, with the one-off cost possibly incomplete |
| B | €25,000 development | Marc Petit, slotwise-context.md | The central case's cumulative contribution passes €25,000 during year 4, with no churn and no added running cost | Not asked | **not conclusive**: depends on A existing; slow payback in the central case only |

The assumptions that drive the result:

| Assumption | Current evidence | Score | How it will be tested | Cost of the test |
|---|---|---|---|---|
| The capability changes deal outcomes (`hypothesis:p6tc`) | Lost-deal notes mention "self-service", not re-read | 1 | Controlled deal test, qualitative, run by Julien Moreau; CRM re-read | Not available |
| 12 new wins in year one (`hypothesis:f5hz`) | Finance's estimate, no basis | 1 | Not testable before launch; bounded by the deal test's reasons | |
| The one-off cost is €9,000 | Finance's driver | 2 | `question:e2wr` | |
| Enough eligible accounts exist (`hypothesis:a4nc`) | Profile in words | 1 | Count from product data, once the threshold is set | |
| No lighter answer exists (reminders) | Not checked | 0 | One question to Product, `question:h6sw` | |

Who pays, and how the value is captured:

| Sub-object | Payer | How the value comes back | Signals observed | Cheapest real commercial test, owner, date |
|---|---|---|---|---|
| A | The field-service company signing Pro (seat not met); the end client uses it and pays nothing | New Pro wins (the case); other possible ways, not in the case: retention of current Pro accounts, or a paid add-on (an offer question, stage 4) | None: no money spent on the problem, no willingness-to-pay result | The controlled deal test, Julien Moreau, date not set |

Strategic value, not monetised: closing a visible gap with the competitor's self-service booking, if buyers do not separate booking from rescheduling. Mechanism: sellers stop losing the comparison in demos. Status: hypothesis. Value not monetised.

## 5. It fits the target customers

Whose customer, with a partner on the table: the end clients are the Pro accounts' clients; whether the partner sees or holds their data is unknown (`question:p8ec`).

| Sub-object | Segments served, and refused | Seats at the buying table | Alternatives used today, ranked | Evidence score |
|---|---|---|---|---|
| A and B | Pro accounts with high-volume dispatch; refused: none named | Uses and suffers: the dispatcher (evidenced). Signs: owner or operations head (not met). Uses the flow: the end client (not met). May block: data protection, the partner | 1. Phoning the dispatcher (doing nothing); 2. the competitor's self-service booking, rescheduling unknown; 3. other workarounds, not reported | 1 |

A strong status quo at no cost to the buyer: the call costs the customer dispatcher time, not money, and nobody has measured it. That is a fit risk, not a messaging problem.

## 6. Constraints and risks

| Item | Reading | Evidence |
|---|---|---|
| Regulation, legal and data | unknown: end clients' personal data, possibly through the partner | `question:p8ec` |
| Partner or channel commitments | unknown: no partner named | `question:z4bj` |
| Technical or operational capacity | unknown: whether €9,000 covers Slotwise's engineering | `question:e2wr` |
| Brand and existing promises | compatible: an optional capability, no price change | Hypothesis, slotwise-context.md |
| Dependency on a third party | unknown: the partner's API carries the flow and charges per use; what Slotwise keeps if it leaves is unread | Finance drivers; path stage |
| Channel conflict and cannibalisation | acceptable: none | Included, no price change |
| Reversibility | acceptable with a mitigation: once Pro accounts' clients use it, withdrawing it costs trust; the deal test keeps the exit open, since nothing is built | Opinion, rocket |
| Likely competitive reaction | unknown | `plan_line:9wja` |
| Adoption and technical risk | unknown: dispatchers may fear losing control of the schedule | buying-table.md, hypothesis |

## 7. Blind spots

- Retention of current Pro accounts: the pain sits with them, yet the case counts only new wins. Finance has no figure (Marc Petit, 2026-12-01).
- The interviews and the CRM notes, seen only through a summary.
- The rival's rescheduling capability: no data.
- Onboarding, the named alternative use of the means: no figures, so the opportunity cost cannot be weighed.
- Questions: `question:a8tf`, `question:e2wr`, `question:p8ec`, `question:h6sw`, `question:z4bj`, `question:d5kx`, `question:r2kd`.

## Deliverables behind this case

| Deliverable | File | Date | Evidence score |
|---|---|---|---|
| One-Hour Draft | draft.md | 2026-12-01 (v2) | |
| Terrain Read | terrain-read.md | 2026-12-01 | 1 |
| Field read (Part 1) | battlecard.md | 2026-12-01 | 2 |
| Buying Table | buying-table.md | 2026-12-01 | 1 |
| Finance drivers | slotwise-context.md | undated | 2 (named owner, no basis for the forecast) |

## Decision record

| Sub-object | Decision | By | Date | Differs from the recommendation |
|---|---|---|---|---|
| A | pursue, capped at €12,500 for year one (integration €9,000, support €2,000, launch GTM €1,500), nothing more without coming back to the deciders; conditional on validating uptake and attribution, the CRM re-read and the qualitative sales test run in parallel and reported at the go / no-go (decision:w5hn) | Sophie Laurent, with Marc Petit | 2026-12-01 | Yes: recommendation was reshape (test first). Risk accepted: the path and offer work, and the €9,000 integration, can proceed before any evidence that the capability changes deals; that evidence now arrives at the go / no-go, after the integration spend |
| B | park (decision:c9tr) | Sophie Laurent, with Marc Petit | 2026-12-01 | No |

The deciders' words, as said: "We pursue A, but capped: the budget is Finance's named first-year costs (integration €9,000, support €2,000, launch GTM €1,500) and nothing more without coming back to us. It is conditional on validating uptake and attribution: run the lost-deal re-read and the qualitative sales test in parallel, and report them at the go / no-go. B, the €25,000 enhancement, is parked."

## Revisions

- 2026-12-01 · conditions re-read on the day of the decision: "it is worth it" for A, the one-off cost is now confirmed complete (Marc Petit: the €9,000 covers the partner integration and the Slotwise-side work on schedule rules, `question:e2wr`); the worth-it test stays not conclusive, since the central case still rests on an assumption scored 1. Horizon and envelope now given: year one, inside the cap (Sophie Laurent, `question:a8tf`). Other conditions unchanged.

## Changes

| Date | What changed | Evidence behind it |
|---|---|---|
| 2026-12-01 | Decision recorded: A pursue (capped, conditional), B park; revision line added | Decision of Sophie Laurent with Marc Petit, reported by Léa Dubois |
| 2026-12-01 | First version, assembled for Sophie Laurent and Marc Petit | Stage 1 deliverables, Finance drivers, answers of Léa Dubois 2026-12-01 |
