# invest: Invest in What Moves the Business (discipline 12)

Apply [decision economics](economic-reading.md) to the next commitment. Keep a light case short. Separate recommended scope from authorization and cite evidence at the claim.

"Your roadmap is a budget." Treat the roadmap as an investment portfolio. Each funded line states the return it must produce, someone outside Product is committed to the result, and theses are checked against what happened. An infinite backlog is not prioritised, it is sorted; a finite envelope forces the real question: is this worth doing instead of the best alternative? Time is the most expensive money you spend: a sprint is ten days of salaries spent to create more value than they cost. The request queue hides an asymmetry: all the gain is on the requester's side, all the cost and risk on Product's, which becomes an order-taker for people who pay nothing to order.

Grow measures the outcome, then moves the money, and `invest` is where the money moves: before the build, which bets deserve it; after the launch, whether the return came, and where the next tranche goes. It is also where money disappears quietly: features nobody uses, launches that make noise and land nowhere, pipeline rented more expensively every quarter. Its question at every moment: what return did we expect, and did we get it?

## Where it works in the journey

On the map `invest` is the twelfth discipline, in the Grow pillar; on a project it works from the start ([journey.md](journey.md)). At intake it asks for the study's envelope. At the business case it asks what the decider would invest and what the same means would deliver otherwise. It leads the path decision, the path gate: the investment line is written there, before the build, the purchase or the agreement is committed. At readiness it underwrites the launch tranche; at the review it reads expected against actual return and moves the money.

## Run it when

Prioritising a roadmap or a quarter, a large request arrives from Sales or a big account, an investment case is needed for a bet already through the business case gate, a bet should be stopped, or the audit scored 07 at 0 or 1.

## Context needed

From PMM.md: segments, metrics, evidence, who decides the roadmap. If missing (in Assist, assume and name; in Decision, ask after the provisional assessment), the questions: the capacity available (builders x weeks), the candidate bets or the specific request, and who decides. The PM and product leadership decide; the PMM brings sourced insight, revenue at stake and evidence.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: the Investment Board

Change chairs: chair an investment committee, not a request queue.

### 1. A budget, not a backlog

Set the envelope (builders x weeks in the quarter) before looking at a single request. Every yes is a no to something else: name it. If your backlog has no cap, you are accumulating and calling it allocation.

### 2. Underwrite each bet by its return, not a score

**The business reading, at rough grain.** A product marketer's job is to care whether the thing makes money, so every bet answers four questions, in orders of magnitude with the formula shown, not in a model exact to the unit:

- **Top line or bottom line?** Does it bring or keep revenue (new customers, expansion, price, retention) or widen margin (cost to serve, cost to acquire)? Name the line of the accounts it moves.
- **What return, roughly?** What it should bring over the horizon against what it takes, as the team sizes it.
- **Payback?** About when what it brings covers what it took.
- **What does it cost to acquire a customer on the route it will use?** Self-serve, sales, partners and paid channels do not cost the same; a return that ignores the cost of the route is overstated. The figure is asked of finance or of whoever runs the route (see `distribute`).

A range is enough to decide. Costs still come from the team; a missing one leaves the answer open, and the skill says which one.

An underwriting sentence: moves what (revenue, retention, margin), by about how much, at what time cost, how anyone will discover it exists, "we know it is wrong if [signal] by [date]", funded instead of what. The sentence also serves as the stop criterion. RICE and its cousins are at best tie-breakers. A defensible range beats a false decimal. Four quick estimation techniques: count the digits (order of magnitude), t-shirt sizes, worst case and best case (a profitable worst case is enough to decide), the 5x or 10x rule.

Reason in **ambition** (what the problem is worth, to the user and the company, in money) and **appetite** (what you accept to invest, capped): theoretical ROI = ambition / appetite; rank by the ratio, not by a score. Price the fix in the same unit as the gain: six months of engineering for a small recurring revenue is a real problem and a bad trade. Judge an item on the money it moves, not only the money it collects: a product can lose on its own line and open the door to the rest of the range; name the line through which the return arrives.

**Surface test.** Name the surface that will carry discovery (empty state, onboarding checklist, trigger) and size it: the number of users who cross it each month is the adoption ceiling, knowable before writing a line of code. Ask whether the feature makes distribution (a shareable artefact, an invited collaborator, an indexable page) or only consumes it; put the surface in the build estimate. "We'll announce it" is not a surface. A feature with no surface is a bet you have already lost and not yet paid for.

Orders of magnitude of payback by horizon, to adapt: optimisations in a few months, key features in six to twelve months, structural bets in one to three years.

**The return model**, only for a bet that needs more than a range (a new paid line, a structural bet), and usually built with finance: the four questions above are enough for most bets. Build it period by period over the horizon, in six blocks: volume (eligible accounts, reach, trial, conversion, the item's own churn); price realised after discounts; revenue, direct plus indirect (accounts won, churn avoided, upgrades triggered) minus what it cannibalises in existing lines; variable costs (infrastructure and inference, third-party and payment fees, support per account, commissions); fixed running costs (maintenance, tooling, ongoing marketing); one-off investment (discovery, design, build, legal, launch, enablement). Every cost line comes from the team that carries it, with its date, never from Claude: an empty line leaves the model "not conclusive". The discount rate and the bar come from finance. The formulas:

- attach rate = paying accounts of the item / eligible accounts;
- gross margin = (revenue − variable costs) / revenue; contribution = revenue − variable costs − fixed running costs;
- ROI = (cumulative contribution − investment) / investment; payback = the period when cumulative contribution covers the investment (say whether each year's return is one cohort or adds to the previous ones, and with no retention figure from the team give both the reading with every customer kept, labelled favourable, and the simple reading on one year's return; never only the favourable one); net present value = each period's contribution discounted at finance's rate, minus the investment;
- value of one adopter = monthly revenue × gross margin / monthly churn of the item; ARPU uplift = (ARPU after − ARPU before) / ARPU before.

Retention value (accounts saved × their remaining contribution) stays on its own line, outside the total, until it is measured against a comparable group that did not get the item: adopters are often the accounts that were going to stay anyway. Then move each assumption alone, by a step the team chooses, and rank them by effect on the result. An assumption at the top of that ranking with low confidence is the first discovery test; the two or three at the top become the indicators `loop` watches after launch, with their thresholds set before D0.

### 3. Make the requester a co-investor

For each material gain, name who controls the lever and who can commit the budget or capacity. Record the commitment or the condition that still awaits confirmation.

For each request: "what will you invest to make this succeed?". Small bets (cognitive currency): discovery, framing the real need, help on pricing, evidence rather than opinion, access to customers ("if you cannot give me access, how can you promise these leads?"). Big bets (operational currency): owning enablement, stepping in at launch, being the named champion, committing to a pipeline or adoption number. In product-led companies nobody has field time: currencies become committed marketing budget, a friction ceiling accepted outside Product, an activation or expansion number owned.

Give your share first: Product commits to engineering time counted in return rather than output, profitability rather than volume, performance reported after release whether flattering or not, and the amplification that carries the thing to market. Capital on one side of a table is not a table. It is a toll booth with good manners. The requester's willingness to invest is the fastest signal of their conviction, never of market demand. A co-investor who only hears from you at funding time is a donor. Prefer an iterative pitch to a big business case; take a business case apart in two steps (is it in an investment zone of the strategy? then a financial adviser's reading: haircut, worst case).

### 4. Fund in tranches, set the stop in advance

Discovery, then MVP if the thesis survives and the co-investor is still there, then scale if the MVP earns its leading indicators. The stop threshold is decided while the bet is still abstract; later, with a committed team and sponsor, sunk cost decides for you. The last tranche carries a kill criterion after launch too: the indicator from the landing definition of `launch`, the threshold below which the item is fixed or withdrawn rather than carried, and the review that reads it. Two triggers stop a bet: it crosses the threshold, or it loses its co-investor. Move the budget to the next request: that is the budget doing its job.

## Discovery as due diligence

Before funding the next tranche, discovery is neither brainstorming nor user research alone: it is due diligence that turns theoretical ROI into adjusted ROI. Rule out strategic risk first (alignment with the vision), then score confidence 1 to 5 on three pillars: viability (profitability, competition, willingness to pay, regulation), desirability (enough pain, recurring use, retention), feasibility (complexity, costs, timing, dependencies), separating confidence in the problem from confidence in the solution. The lowest-confidence points become the discovery priority; an expert matrix says who can lift each risk. Size discovery appetite to confidence (high: a week at most; low: two to four weeks), with a cap and no endless discovery. Prioritise tests (not bets) by possible impact on ROI, test reliability and effort. Count the options discovery opens (stop and save, extend to an unexpected segment, pivot to an adjacent need). Then decide: stop if ROI becomes insufficient for the appetite, continue if confidence rises, invest more if major potential opens; keep a shared discovery log. "Yes, that looks great" is politeness, not proof.

Evidence confidence scale (to qualify a bet's confidence): 0 "I think", 1 usage data, 2 user interviews, 3 user tests, 4 A/B tests, 5 in production. Impact criteria to tick: time saved, money gained or loss avoided, data quality, image, user experience, reusability, differentiation, deadline, criticality (up to regulatory), risk of not doing, technical debt, dependencies.

## Saying no, publicly

A published list of what you will not do (item, problem, benefit not delivered, reason), with the single trade-off behind the cancellations, and two blind spots to handle: who gets back to those waiting for the feature, and the fact that a cancellation with no resumption date becomes invisible debt. A roadmap that never says no is a wish list. Requests from large accounts go through the same underwriting sentence as the others. Compare feature adoption with what was expected, and treat a feature paid for but unused as a renewal risk.

## PMM's role

Sourced insight before planning, feature-to-benefit, product pitch and ROI per building block, split between base and premium, a filtered and prioritised list of field requests (rather than ten unranked requests knocking on the PM's door). The PM and product leadership decide.

When the PMM brings a bet to the roadmap, the pitch is an evidence pack, not a slide of opinions: the customer problem with a graded verbatim and a number, lost deals and their value, churn tied to the gap, test results, rivals' moves. It states the cost of delay per month (revenue not earned plus revenue at risk), the minimum scope of version 1 and what can wait, what would be deprioritised and what that costs, an ask sized to the smallest commitment that reduces uncertainty (usually the discovery tranche), and the PMM's own commitments: tier, launch plan, adoption threshold, revenue target. Pre-wire the decision: meet the product, engineering, finance and sales leaders one by one beforehand and bring their objections answered. A proposal first seen in the review gets argued in the review.

## Cover everything

Walk this list for the envelope and for each bet; each line is covered, not applicable (say why), or a gap.

| Input or signal | What to look at | What it reveals | Cadence |
|---|---|---|---|
| Capacity | Builders x weeks in the quarter, minus run work, irritants and unplanned already committed | The real envelope | Each quarter |
| Where requests come from | Requester, segment, revenue of the accounts behind each request, number of accounts | Weight by revenue, not by volume or rank | Monthly |
| Cost of delay | Revenue not earned and revenue at risk for each month the bet waits | Urgency that is not a wish | Per bet |
| Lost deals citing a gap | Losses tagged "missing feature", checked by interview (sometimes the feature exists) | Revenue really at stake | Monthly |
| Churn and contraction tied to gaps | Exit reasons, downgrade reasons, renewal risk notes | Retention at stake | Quarterly |
| Use of what already exists | Adoption and depth of recent features, paid features unused | What not to build; unused paid features as renewal risk | Quarterly |
| Past bets | Expected against actual return, adoption against threshold, stops decided | How good the estimates are, and the bar | Each quarter |
| Billing and packaging fit | Is it billable, in which plan or add-on, does it move the value metric (see `price`) | The line through which the return arrives | Per bet |
| Field readiness | Who will sell, support and enable it, at what cost in their time (see `launch`) | Whether the return can reach customers | Per bet |
| Discovery surface | Traffic on the surface that will carry it (empty state, onboarding step, trigger) | The adoption ceiling, before any code | Per bet |
| Cost | Build range, run and inference cost, support load, technical debt created | Appetite and true time cost | Per bet |
| Dependencies | Data, partners, legal, security, other teams | Feasibility risk and hidden delay | Per bet |
| Co-investor commitment | What the requester invests, in writing, with a name | Conviction, and who answers for the result | Per bet |
| Competitive moves | Rivals' releases and changelogs (from `compete`) | Parity against differentiation | Quarterly |
| Dated catalysts | Regulatory dates or platform changes that force a feature (from `market`) | Bets with a deadline that is not a wish | Quarterly |
| Strategy fit | Investment zones and the annual direction | Strategic risk, the first filter | Each quarter |
| Evidence confidence | Each bet on the 0 to 5 scale | Where discovery must go first | Per bet |
| Stopped and refused items | Who waits for them, what they were told, resumption date | Invisible debt with customers and Sales | Quarterly |

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **CRM**: requests linked to opportunities and accounts, losses tagged with a missing feature, revenue of requesting accounts, renewal risk notes.
- **Docs and wiki**: specs, roadmap, past business cases and retrospectives, the annual direction document.
- **Analytics**: adoption and depth of recent features, traffic on the surface a bet will use.
- **Support tool**: feature requests and their tags, weighted by the revenue of the accounts behind them.
- **Project tool** (for example Jira or Linear): capacity, estimates, what was actually shipped last quarter.
- **Call recordings**: the request in its context, and what the customer would do without it.
- **Web search**: rivals' changelogs and releases, regulatory dates.

A bet funded on revenue at stake is settled by two sources of different kinds (CRM losses and buyer interviews, ticket volume and usage).

## Deliverable

Fill [templates/investment-line.md](../templates/investment-line.md) for each bet under discussion; for a path that buys or partners, its short variant, which keeps the four business questions. For a bet with low confidence, add [templates/discovery-due-diligence.md](../templates/discovery-due-diligence.md).

## Checks

Red flags: the last three items came from the same function; a business case written after the decision; the requester's only contribution is the request; capacity with no number; no stop criterion; a cost line with no owner from the team; retention value added to the total before a comparison group measured it. If a senior request passes on rank, you are running a court. Threshold to set: the share of funded capacity (not of item count: small items hide free yeses) that carries a co-investor outside Product. Closing question: what did we stop last quarter? If nothing, the budget has no bar.

## Next command

- The bet is funded: plan its landing now, not at release: `rocket launch`.
- Confidence is low on willingness to pay: `rocket price` (price test).
- Evidence behind the bet is anecdotal: `rocket loop`.
