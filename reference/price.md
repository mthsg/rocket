# price: Design Your Revenue (discipline 06)

"Revenue is not discovered, or negotiated, or copied from a competitor. It is designed." Packaging, price and model: a value metric that rises with the customer's success, tiers that each serve a real segment, and pricing with an owner, a roadmap and governed discounts.

Pricing is the most powerful and least managed lever: treated as a one-off event, with no owner, no roadmap, no experiment and no quarterly review, because cuts arrive faster and harder than rises for whoever touches it. When it is touched, it is usually downwards: underpricing, out of fear rather than evidence, is far more common and costly than overpricing, and attracts the most price-sensitive customers, who churn and cost most to serve. Models are public; what separates the companies that compound is measurement, discount governance and migration.

## Run it when

A price is to be set or changed, a new feature has to be placed in a plan, discounts vary by seller, the seat stops tracking value, a free plan is debated, an offer decision goes to the leadership team, or the audit scored 06 at 0 or 1.

## Context needed

From PMM.md: product and offer, value metric, segments, real alternative, metrics (realised price, discount, net and gross retention), who owns pricing. If missing (in Assist, assume and name; in Decision, ask after the provisional assessment), the questions: current plans and prices, the decision at stake and who takes it, and what evidence of value and willingness to pay exists. Price without a named alternative is a guess: if 02 or 04 are empty, label the ceiling as a hypothesis and recommend `compete` or `position`.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: Designing the Price

Four passes, in order.

### 1. The value metric

The most important decision, above the number itself: the smallest unit that passes three tests, all mandatory. Does the customer link it to the value received? Does it grow naturally when they succeed? Can you measure it reliably and show it on the invoice? Good complementary practice: a unit the customer's finance team understands and can forecast, on one or two axes at most.

Pick the unit that makes the invoice rise when the customer wins: expansion becomes automatic, with no upsell conversation. A flat seat makes a heavy and a light user pay the same: it leaks both ways; you can keep it honest by automatically crediting inactive seats. Complementary test: if your largest customer replaced part of its teams with AI agents, would your revenue there rise or fall? If the current unit fails, put a second meter beside the seat before the seat stops counting. A price that rises with your roadmap instead of with your customer's results is a toll.

Exercise: divide what your ten largest accounts pay by their volume of the value unit; the gap between the highest and lowest effective price is the leak. If that denominator cannot be computed, the measurability test has failed.

### 2. The model

Name who can change the price, approve exceptions and provide the data to measure the result when a decision depends on them. State any missing authority as a condition of the recommendation. The model must fit the value metric and the buyer. Choice rule: usage for infrastructure and APIs; seat, for now, for collaboration; outcome if the result is measurable and attributable; hybrid (committed base for predictability, metered part for expansion) by default; never copy the model of a company whose value metric differs. State the floor if usage drops to zero and the gain when the customer doubles.

Two warnings: a transaction commission is exposed to compression (you end up handing scale economies back to the customer) and, with no flow beneath the software, does not allow free; outcome pricing requires defining exactly what counts as a delivered outcome, or it profits from ambiguity (attribution, measurement window, under-reporting, vendor exposure: a base plus a bonus limits the risk). Usage needs guardrails (caps, alerts before the invoice, floor). With AI, measure inference cost per customer from day one and never absorb unlimited usage in a fixed seat. Facing a buyer who refuses usage (conservative procurement, finance forecasting on the contract), hybrid is the first answer; the second is an annual indexation clause, easier to obtain at signature than afterwards.

In Assist, when choosing how to package one feature, give the provisional recommendation first. Contrast the requested options and any materially different higher-tier option in one line each, stating when it would win. Close with only the decisive inputs, at most three direct questions.

Then the way in, which the model alone does not settle:

| Access | Fits when |
|---|---|
| Free for all | It drives acquisition or spread, and its marginal cost stays near zero |
| Freemium (limited free, paid beyond) | Value is discovered by use and the free limit sits below the value moment of the paying segment |
| Free trial (full access for a period) | Value is clear within the trial window |
| Reverse trial (full access, then down to a free plan) | The paid value is felt in use and its loss is noticed |
| Included in a tier | The feature is what differentiates the plans |
| Paid add-on | Strong value for a subset only |
| Usage-based | Value and cost both scale with consumption |
| One-off purchase | Durable value with no ongoing cost to serve |

Free is decided once, with its limit: free announced then charged is the trap the offer decision note exists to avoid.

### 3. Packaging and price points

Often a bigger lever than price. Good, Better, Best designed as a path, not a menu: for each tier, who it is for, its role in the path, what forces the move to the next, the expected share of new deals. One target "most popular" tier, the one the economics wants to sell; valuable features fenced upwards; additional willingness to pay in add-ons; the anchor tier is not decorative; standardise the number of users per tier; sometimes prefer a capacity limit to a feature limit, so the upgrade is triggered by the customer's success; an underpriced entry tier is a leak.

Rethink the assembly before touching the list price: customers feel they are choosing a higher tier rather than paying more for the same thing. Each new feature is placed on purpose, from two readings measured in research, not debated: how many target customers want it, and how much they would pay for it.

| | Low willingness to pay | High willingness to pay |
|---|---|---|
| **Wanted by most** | Include in all plans: it holds retention and the base price, and is monetised there | Anchor of a higher tier: the main reason to move up |
| **Wanted by few** | Do not build, or keep it minimal | Paid add-on, sold to those who value it |

Then check margin and expansion, and cannibalisation: which plan or add-on loses revenue when this one exists, and which customers will move down rather than up. A feature that looks like a killer can be an expected basic: check before removing it from a plan. Stay readable next to rival models, because the prospect will compare side by side.

**Price points** come from three readings set side by side, never from one. Value sets the ceiling: the gap with the real alternative from the positioning brief; the share of it you capture is a team decision, read from your own deal history, not a rule. Willingness-to-pay research sets the range: Van Westendorp's four questions give an acceptable range, Gabor-Granger (buy or not at successive prices) a demand curve, conjoint the trade-offs between features and price, which also informs packaging. Competitive reference sets the anchor the buyer already holds, adjusted for your differentiation. Unit cost sets the floor. It never sets the price. When the three readings disagree, the gap is the finding: state it before choosing.

### 4. Governance

Where design becomes execution.
- **Measurement**: instrumented, visible to the customer, capped, alerted before the invoice. Surprise invoices produce revolt, not revenue.
- **Discounts** (practitioner rules, see sources): a standard ceiling in single digits, deeper only against a multi-year commitment, authority written by level with its approval threshold, sellers paid on net rather than list. The discount becomes the new reference at renewal. Write the policy before launch: a launch offer has a stated end date; added value (longer trial, onboarding, extra usage) before price cuts; an early-adopter price locked for a set period only against something given back (feedback, a reference, a case study). Never discount to make up for unclear value: fix the message first.
- **Migration**: who is protected, for how long, how existing customers move, deliberately and in stages. A model change imposes an accepted temporary dip. Customers revolt at surprise, not at price: notice, a recognised floor, temporary grandfathering.
- **Governance markers** given by rocket.pm practice as reference points, not benchmarks (see sources): net retention above 110 % read with gross retention above 90 %, subscription gross margin above 75 %, acquisition payback under about 15 months, LTV / CAC on the paying cohort above 3, Rule of 40 with the stated profitability definition. Alert threshold: when net retention falls under 100 % or gross under 88 %, it is a pricing problem growth is temporarily hiding.
- Last question: who owns pricing, not as an annual approval but as a living product surface with experiments and a roadmap?

Arithmetic to do once: a 20 % discount on a product at 70 % margin cuts the profit on that customer by nearly 29 %, not 20 % (calculation taken from OpenView). Compare the lifetime value of discounted customers with full-price customers.

Changing a price: change one lever at a time (placement, limit, metric or level), with a control group when you can, so the effect can be read; test first on new customers or one segment; design what the next cohort signs and the migration at renewal (answer to "our contracts are signed"); fix a self-inflicted mistake quickly. A simple pricing V1, owned as a transitional step, beats a perfect grid never launched.

## The offer decision note

When an offer choice goes to leadership (include a feature in the base plan, offer it then charge, sell it as a paid module, a hybrid), compare the options on the same explicit criteria in one table: short-term revenue, medium-term revenue, risk with the channel or network, partner commitments, go-to-market speed, defence against "free elsewhere", monetisation optionality. End with a labelled opinion and the thresholds that will decide the next step. A choice made by eliminating short-term risks rather than by value anchors a bad price for a long time.

How to build it:
- **Options.** Usually four families: in the base plan (fast, parity or gift, hard to reprice later); offered then charged (looks optional, reproduces the "free announced then charged" trap and needs a second monetisation launch); a paid module or add-on (revenue now if adoption follows, slower go-to-market, packaging work); a hybrid (the first version included, monetisation reserved for a distinct future layer, so the paid scope is new value rather than a withdrawn gift). Add any option the context calls for.
- **Evidence first.** State what exists on value, willingness to pay and usage, with its level. If the beta produced no verbatim on perceived value or price, the note says so and the recommendation is a hypothesis.
- **Read what each option is worth and what it takes**, as a range from the team's figures (a cost the team has not given stays a variable, never estimated here), and read it against the strategic tension in PMM.md (for example a free alternative against a paid offer).
- **Blocking prerequisites**: a written partner or network commitment if one exists only orally, one product description, the KPIs and thresholds that will decide the next step, instrumented before day 0.
- **No recommendation by postponement.** "Decide later" is an option only with a plan to gain the hindsight it waits for: which metric, which threshold, which date, who reads it.

## PMM's role

Depending on the organisation, the PMM owns the price or feeds it; say so explicitly in the decision roles of `PROJECT.md`. The rocket.pm position: price is a business decision owned by whoever owns revenue (revenue leader, RevOps or BizOps, with finance); the PMM brings perceived value, segments, alternatives (rivals, workarounds, doing nothing), packaging, runs willingness-to-pay tests and translates the decision into a promise (authorised wording, communication of a price change, grandfathering). A price set without the market in the room is a bet. A PMM not yet in pricing discussions invites themselves in: spot the signals, take stock, build the link with sales, understand closing, do the customer research, watch competitor prices, identify stakeholders, reassure, then build a business case.

## Passes the project's profiles add

- **A partner sets the customer's price** ([profiles.md](profiles.md)): do not design a price. Fill the "Partner-paid revenue" section of the template: who sets and can change the price, the base of our share and what is taken off before it, the share and what moves it, who bills and collects, what we keep per customer, the exit terms.
- **After a purchase**: harmonising two price lists is a price change; run the migration and grandfathering passes on the acquired customers.

## Cover everything

Price is the lever with the most inputs nobody looks at. Walk this list before any recommendation; each line is covered, not applicable (say why), or a gap.

| Input or signal | What to look at | What it reveals | Cadence |
|---|---|---|---|
| Price list and its history | Plans, list prices, limits, add-ons in force, and every past change with its date | The baseline and what was learnt from past moves | At each review |
| Realised price | Invoiced amount per account against list, by segment, seller and quarter | The leak between the price you set and the price you get | Quarterly |
| Discounts | Depth, frequency, approver, timing (end of quarter), stated reason, effect on renewal | The governance gap, and the reference you are creating for renewals | Monthly |
| Value metric data | Usage of the billed unit per account; effective price per unit across the largest accounts | Whether the unit tracks value; the leak exercise | Quarterly |
| Revenue per account and expansion | Expansion revenue, upgrades triggered by limits, downgrades, contraction | Whether the invoice rises when the customer wins | Quarterly |
| Retention by plan and price point | Net and gross retention, churn reasons that cite price | Price-induced churn, an entry tier that leaks | Quarterly |
| Win/loss on price | Losses attributed to price, verified by interview; deals where price was not the issue | Real price sensitivity, against the CRM label | Monthly |
| Competitors' pricing | Pricing pages and their archived history, packaging, published discounts, what prospects report being offered | Reference prices, the comparison set, packaging gaps | Monthly |
| Cost of the status quo | What the alternative costs the buyer: staff time, agency fees, errors, tools stacked | The ceiling, in the buyer's numbers | Per segment |
| Willingness to pay | Value interviews, Van Westendorp, Gabor-Granger, conjoint, fake door, pricing page tests, a new price on new customers only | Evidence for a level or a structure, rather than a debate | Per decision |
| Cost to serve and margin by plan | Hosting, inference cost per customer, support, payment fees, onboarding | The floor, and plans that lose money at scale | Monthly when usage drives cost |
| Billing capability | Can the billing tool count the unit, prorate, show usage, alert before the invoice, handle credits | Whether the design can be executed | Before any change |
| Contracts | Terms, indexation clauses, renewal dates, grandfathered cohorts, most-favoured-customer clauses | Migration constraints and the calendar of renewals | Before any change |
| Sales compensation | Paid on list or net, discount authority by level | The incentive behind discounting | Yearly |
| Pricing page behaviour | Visits, tier clicks, plan chosen, monthly or annual toggle, exits to "contact sales" | How the page frames the buyer | Monthly |
| Billing complaints | Tickets on surprise invoices, confusion, refunds, failed payments | Whether measurement is visible and accepted | Monthly |
| Tax, currency, invoicing rules | Local taxes, currencies, payment methods, electronic invoicing obligations | Whether a price can be applied in a market | Per market |
| Procurement norms | Budget cycles, preference for fixed fees, approval thresholds by segment | Which model a buyer will accept | Per segment |
| Internal alignment | The alignment check answers across go-to-market | Whether the field can explain the grid | At each change |

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **CRM**: revenue per account, discounts and their approvals, losses with a price reason and their notes, expansion and renewal opportunities.
- **Billing**: invoiced amounts against list, usage of the billed unit, plan mix, upgrades, downgrades, credits, failed payments.
- **Analytics**: pricing page behaviour, plan limits reached, features used by plan.
- **Support tool**: billing tickets, refund requests, confusion about plans.
- **Call recordings**: price objections in the buyer's words, competitor prices and discounts cited.
- **Docs and wiki**: price books, contract templates, past pricing decisions and their outcome.
- **Web search**: competitors' pricing pages and their archived versions.

A price recommendation is settled by two sources of different kinds (realised price in billing and buyers' words in calls, a test result and win/loss).

## Deliverable

Fill [templates/pricing-design.md](../templates/pricing-design.md): argued value metric, model and access, tier architecture with feature placement and price points, free and discount rules, monetisation and migration plan, price test plan (Van Westendorp, Gabor-Granger, conjoint, fake door, test pricing page), alignment check. For a leadership decision, add [templates/offer-decision-note.md](../templates/offer-decision-note.md).

Alignment check: ask several people in go-to-market the same questions (number of products, number of tiers, features per tier, average price) and compare the answers.

## Checks

Traps: a seat that stops tracking value; free announced then charged; an offer decision made by eliminating short-term risk rather than by value; pricing treated as a one-off project; the end-of-quarter discount become a reflex.

## Next command

- The new price or package needs to reach the market: `rocket launch`.
- Expansion should come from the value metric: `rocket expand`.
- Wording of the change for customers: `rocket message`.
