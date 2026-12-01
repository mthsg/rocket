# Ideas

## Parked, with their trigger

| Idea | Trigger that reopens it | Who watches it | Since |
|---|---|---|---|

## Log

| ID | Date | Idea (as a problem) | Brought by | Verdict (study, merge, park, drop) and deciding line | Decision, by whom, date | Project or card |
|---|---|---|---|---|---|---|
| idea:r7sk | 2026-12-01 | Clients of Pro customers cannot change a visit without repeated calls to the dispatcher (rescheduling, not self-service booking in general) | Léa Dubois, Product Marketing lead | Study (opinion, triage batch); deciding lines: evidence (medium) and intensity (unknown) | Study, not a feature build: Claire Martin, VP Product, 2026-12-01 (decision:k3vb) | pmm/slotwise-rescheduling/ |

## Cards

### [idea:r7sk] Pro customers' clients cannot change a visit without repeated calls to the dispatcher

- Original wording, brought by, date: "Add self-service rescheduling for our Pro customers"; brought by Léa Dubois, Product Marketing lead; 2026-12-01.
- Confidentiality: open (default, no source).
- Who has the problem, when, how often: dispatchers at Pro-plan field-service companies, each time one of their end customers needs to move an appointment; "frequent" in 11 of 16 discovery interviews (fact, slotwise-context.md, discovery set). How many of the 450 customers are on Pro, and how many calls per week, is unknown.
- Problem as restated, confirmed by whoever brought it: confirmed by Claire Martin, VP Product and roadmap owner, relayed by Léa Dubois, 2026-12-01: customers need to change visits without repeated calls to the dispatcher; rescheduling, not self-service booking in general.
- Evidence brought: 16 discovery interviews, 11 describing frequent rescheduling calls, 6 with a recent concrete example (fact, discovery set); 22 CRM lost-deal notes mentioning self-service (fact about what the CRM holds; they do not show that the missing feature caused the losses, and "self-service" may mean booking rather than rescheduling: hypothesis, inferred from slotwise-context.md).
- What customers do today instead: their end customers phone the dispatcher, who moves the appointment by hand (fact, slotwise-context.md). Whether some use a workaround (SMS, email, a third-party booking tool) is unknown.
- If nothing is done for a year: dispatcher time keeps going to rescheduling calls; the competitor that offers self-service booking keeps a talking point in deals (hypothesis, inferred from the discovery set and the lost-deal notes). Effect on churn of current Pro customers: unknown, no source.
- Benefit expected: new customers (Finance forecast: 12 incremental full-year-equivalent customers in year one at €1,800 ARR each; fact as a team estimate, Finance owner); possibly retention and cost to serve for customers (hypothesis, no source). No price change is proposed, and the capability is optional within Pro, so all revenue must come from wins or retention, not from upsell (fact, slotwise-context.md).
- Urgency and why: a competitor has self-service booking (fact, slotwise-context.md); no deal at risk or date named.
- Confidence of whoever brought it: not stated.
- Evidence check: read slotwise-context.md, the only file in the workspace (no PMM.md, no CRM, support or analytics connector used). Nothing further pulled; the 22 lost-deal notes and the interview transcripts themselves were not available to re-read.
- First guess at the path (opinion, one line each):
  - Build: possible, but the Finance drivers mention a partner's ongoing API charges, which suggests the scheduling layer is not meant to be built in-house.
  - Buy: no sign it is needed; rescheduling is a capability, not a company.
  - Partner: likeliest candidate, inferred from the €9,000 one-off integration and the partner API charges in the Finance drivers. The study should check which partner, its terms, and what happens to the feature if the partner raises prices or exits.
- Would something that already exists solve it: unknown. Check whether Slotwise already sends appointment confirmations or reminders (SMS, email) that could carry a "request a new slot" reply routed to the dispatcher, which might remove most calls without a new object.

| Line | Strong, medium, weak, unknown | Reason | Status |
|---|---|---|---|
| Frequency | Medium | 11 of 16 interviews describe frequent calls; share of Pro customers and call volume unknown | Fact (discovery set) for the interviews; extent unknown |
| Intensity | Unknown | Annoyance is shown; whether it blocks purchases or causes churn is not. The 22 lost-deal notes mention self-service but do not establish cause | Fact for the notes' existence; cause unproven |
| Strategic fit | Unknown | No PMM.md and no stated strategy; serves the existing Pro plan and closes a gap with one competitor | Hypothesis, inferred from slotwise-context.md |
| Reach | Strong | Existing Pro customers, reached through the product itself; the end customers are reached through them | Hypothesis, inferred from slotwise-context.md |
| Evidence | Medium | Two kinds of source (interviews, CRM notes) point to the same theme, but neither ties rescheduling to revenue | Fact for the sources; link to revenue is a hypothesis |
| Rough feasibility (from the team) | Unknown | Finance gives a €9,000 one-off integration cost; no delivery time or engineering view given | Fact (Finance owner) for the cost; effort and time to be given by the team |
| Constraints and dependencies | Medium | Depends on a partner's API and its ongoing charges; end-customer data (names, addresses, slots) passes through it | Hypothesis, inferred from the Finance drivers |

First arithmetic for the business case, on the Finance owner's drivers only (no figure added by rocket):

- Contribution per incremental customer: €1,800 × 70% = €1,260 a year.
- Year-one cost on the drivers: €9,000 integration + €2,000 support + €1,500 GTM = €12,500.
- Year-one break-even: €12,500 / €1,260 = 9.9, so about 10 incremental full-year-equivalent customers. The forecast is 12: the year-one case holds, with a margin of about 2 customers (year-one net about €2,620). From year two the one-offs drop away (about €15,120 contribution against €2,000 support, before any churn).
- Proposed enhancement after launch: €25,000 for 3 more customers a year, i.e. €3,780 contribution a year per cohort. The first cohort alone pays it back in about 6.6 years; with cohorts accumulating and no churn, cumulative contribution reaches €25,000 during year 4 (3,780 + 7,560 + 11,340 = 22,680 after three years). Whether any extra support or API charge comes with the enhancement is not stated. The case should treat it as a separate decision, not part of this one.
- What decides it: whether the 12 incremental customers are real. With no price change, they rest entirely on deals won or kept because of this feature, which the current evidence does not yet show.

Open questions (who can answer each):

- Who brought the idea, and do they confirm the problem as restated? Answered 2026-12-01: Léa Dubois brought it; Claire Martin confirmed the restatement.
- How many of the 450 customers are on Pro, and what share of their dispatcher calls are reschedules? (Product, Support, or product analytics)
- In the 22 lost-deal notes, is "self-service" about rescheduling, booking, or something else, and was it the reason the deal was lost? (Sales owner of those deals)
- What is the basis of the 12-customer forecast: new wins, saved churn, or both? (Finance owner)
- Does an existing confirmation or reminder flow already exist that could carry a reschedule request? (Product)
- Which partner, on what terms, and does end-customer data pass through it? (Product, Legal)
- Envelope of the study (people, time, any spend) and the date its decision is due. (Claire Martin; open questions now live in the project as question IDs)

Verdict (opinion): study · Deciding line: evidence is medium and intensity unknown; the problem is real enough to study, not yet proven to move revenue · Next step: `rocket init self-service-rescheduling`, a feature of the existing Pro plan, candidate path partner, stages 1 to 7 from problem

For a study: what it must learn first, and the cheapest evidence: (1) whether the missing feature costs Slotwise deals or customers: re-read the 22 lost-deal notes for what "self-service" meant and whether it was decisive, then ask the owners of the clearest ones; (2) whether an existing confirmation or reminder flow would remove most calls without a new feature: a check with Product. Either answer coming back negative could end the study early. · Envelope and decision date, given by (who, when): not set yet (Léa Dubois, 2026-12-01); asked of Claire Martin as question:r2kd in pmm/slotwise-rescheduling/PROJECT.md

Decision: study, not a feature build, by Claire Martin, VP Product, 2026-12-01 (decision:k3vb). Project: pmm/slotwise-rescheduling/ (stages 1 to 2), opened 2026-12-01. The card's earlier proposal of stages 1 to 7 is narrowed to the study her decision covers.
