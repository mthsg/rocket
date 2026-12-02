# loop: Close the Feedback Loop (discipline 11)

"Proof beats opinion, as long as it travels." A dashboard reports; a loop decides. Most companies drown in measurement and lack decisions: dashboards, no loop (a disciplined path from a number to a decision, to a reallocation of money and people, and back to the number). Two things break the loop before it starts: measuring the wrong things (lagging, comfortable numbers, revenue and sign-ups, that rise and say nothing actionable) and measuring them crookedly on purpose (redefining an awkward metric until it flatters; any "adjusted" metric that excludes an awkward cost is a danger). Evidence beats opinion, because in a room of brilliant, confident people the opinion that wins is the one with the most power, and power is not correlated with being right.

## Run it when

Reviews open on last month's revenue, customer feedback piles up without changing anything, a disagreement about what to build keeps coming back, nobody can name a metric that was retired, or the audit scored 11 at 0 or 1.

## Context needed

From PMM.md: metrics on hand, evidence on hand, who decides. Plus the current review rituals and dashboards. If data is thin, say so: forty customers make a cohort read by hand, ten calls make a signal, and the absence of a number is itself a finding.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: the Evidence Loop

Three turns, then start again.

### 1. Measure honestly: a leading indicator, read in pairs

Choose a North Star per product line: a leading indicator of revenue that reflects the value the customer actually receives, defined precisely (who counts, which behaviour, which window), looked at every week. Not revenue, not sign-ups, not a count of actives. If your North Star is flat, expect your revenue to be flat. Choose the number that warns you. Change North Star when the product changes its value.

The measurement behind each indicator (the pair, the bridge, the denominators, the events) is agreed before the build: [instrumentation.md](instrumentation.md).

For a project's object, draw the indicator tree: its revenue splits into new customers (reach, conversion, price), expansion (eligible base, awareness, trial, paid conversion) and retention (adopters, their churn gap with non-adopters). Each branch ends on leading indicators, from awareness to renewal. Put every threshold on a node, so a miss points at a branch.

Then no metric alone, always with its correcting pair and knowing how it lies: net retention with gross retention (a comfortable net can rest on a rotting gross); churn and revenue per account of adopters with those of non-adopters (adopters were often the healthiest accounts before adopting: credit the object only against a control group or a cohort matched on prior usage); LTV / CAC with its paid version and by cohort (blended cost hides the expensive paid cohort, and lifetime value is extrapolated from a churn assumption: moving assumed monthly churn from 3 to 5 % cuts LTV by about 40 %); Rule of 40 with the stated profitability definition; a count of "registered" objects with a count of "active" ones. When a pair diverges sharply, investigate the gap, not the flattering half. A benchmark is a post to aim at, not proof you are winning. If a metric does not survive reconciliation with cash, retire it.

### 2. Let evidence beat opinion, including your own

Record an activity, the behaviour it is intended to change and the business outcome as separate readings. For the reading that decides the next move, record the baseline, threshold, date and reader. At review, check what else changed and what the comparison supports.

When there is a real disagreement about what to build, settle it with a test, designed so it can change the decision ([experiments.md](experiments.md)). Short rule: follow the test. Write a charter: which decisions go to a test rather than a meeting, who can launch a test (ideally anyone, without permission), where past tests are archived (check before proposing an idea), the rule that a clear result applies whatever the rank, and named, signed exceptions (contractual obligation, brand commitment, a long bet the short metric cannot see). Two failures frame this turn: not testing when you could have known, and testing, getting a flat or negative result, then shipping anyway because it is "strategic". Expect to be wrong often: at scale, a minority of tests improves the target metric. Test what is reversible, instrument what is not. A push, nudge or campaign is read against a control group held out from it when possible; without one, its reading is a before and after, labelled as such. For a small company, keep the question (when we disagree, what settles it?), not the statistical method.

Evidence is not only numbers: a customer quote is evidence when it has provenance (who, when, in which deal, what they did next). The number says where the business breaks; win/loss interviews and field conversations say why; a reallocation needs both. An anecdote without provenance, the customer the CEO saw last week, is the highest-paid opinion borrowing a customer's voice.

### 3. Reallocate on what you learnt

Find where the funnel breaks before choosing the remedy.

| Where it breaks | Likely cause | First move |
|---|---|---|
| Few in the eligible base know it exists | Reach or targeting | Other routes, in-app exposure, account teams (`distribute`, `demand`) |
| Known, rarely tried | The message does not land | Rework it in customers' words (`message`) |
| Tried, not activated | Onboarding friction or a product gap | Fix the biggest drop (`land`) |
| Activated, not used again | Value occasional or weak | Find the recurring use case, add habit triggers, or reconsider scope |
| Used, not paid for | Price, packaging or paywall position | Retest willingness to pay, move the limit or the plan (`price`) |
| Paid for, then churned | Value for money not sustained | Value report, depth, price review |
| Sellers do not pitch it | Enablement, incentive or confidence | Simpler pitch, proof, incentives (`launch`) |
| Won only with heavy discounts | Value not demonstrated, or price above willingness to pay | Proof first, then price or packaging |
| Won in an unexpected segment | A better ICP | Re-segment, redirect the effort (`buyers`) |

Four levers answer it, each with its evidence: product value (usage, interviews), narrative (message tests, win/loss), packaging and price (conversion and discount data, a willingness-to-pay test), distribution (the funnel by segment and route). Move one major lever at a time, or nobody can say which one moved the number.

Move money and people towards what works and away from what does not, at a regular cadence, with explicit thresholds that force the review: for each major bet, an owner, the deciding metric, a stop threshold, a reinforce threshold, a review date and where freed money goes. Set them cold, with who reviews and what is already agreed: when the number crosses the line, the review is due and its rule is written, so nobody has to win a political battle. Crossing a threshold opens that review with the owner and the decider; it never commits spend, stops an offer or changes what customers get on its own. A loop that produces insights and changes no budget is not a loop, it is a book club. What did we stop this year because the evidence said so, and where did the money go? Rename the budget review a reallocation session. The matching obligation: to co-investors, you owe the reading, at the same cadence and in the same detail, whether the number flatters or humbles.

An **investment review** is the review of one bet by its owner and its decider, on the rule set cold: keep, reinforce or stop the means it receives (on a project, the review gate). Signals that call for one at once: negative contribution margin at scale, net retention under the threshold the team set, payback lengthening with growth. The review checks cohorts, what is shown to be caused by the object, dependencies with other offers, the cadence of the job, what cannot be undone, and the other remedies, before it recommends to stop.

## PMM's role in the loop

A verbatim pipeline: collect customers' words at every touchpoint, tag them, route them to those who decide. A useful data model: a verbatim bank (customer, role, quote, linked motivation) tied to buying motivations (label, description, persona). Weight feedback by revenue: a request from a segment heavy in ARR does not count like a free user's; fix first what blocks revenue, not what is loudest. Arrive at product review with a list already filtered and prioritised from support, marketing and sales. A monthly synthesis classified by problem, segment, impact and source, sent to product teams; each cycle, one product recommendation, one on price, one on message. Launch reviews at fixed dates against a baseline measured before release; an impact log (initiative, metric, verbatim). Close the loop both ways: customers learn what changed because of their feedback (a retention act in itself), and every team gets one page of what was learnt.

## Cover everything

A loop is only as good as the feedback it hears. Walk every source; for each, know who speaks and who stays silent. Each line is covered, not applicable (say why), or a gap.

| Source | What to look at | What it reveals, and its bias | Cadence |
|---|---|---|---|
| Sales calls and notes | Recorded calls, deal notes, objections, requests | Buyers' needs before purchase; biased towards what closes this quarter | Monthly |
| Win/loss interviews | Buyers' words on wins, losses and no-decisions (from `compete`) | Why the business wins or breaks; biased by who agrees to talk | Continuous, monthly synthesis |
| Support | Tickets, chat logs, tags, macros used | Friction and confusion; biased towards the vocal and the stuck | Monthly |
| Customer success | Account notes, business reviews, renewal conversations, churn interviews | Value as lived after the sale; biased towards large accounts | Monthly |
| In-product feedback | Micro-surveys, satisfaction and effort scores with comments, feature votes | Reactions at the moment of use; biased towards active users | Monthly |
| Product analytics | Usage, cohorts, funnels, experiments | What people do, not why | Weekly |
| Experiment archive | Past tests, results, decisions taken | What is already known; stops repeating tests | At each new idea |
| Public reviews | Marketplaces, review sites, app stores | Unprompted judgement, comparisons; self-selected | Quarterly |
| Communities and social | Forums, user groups, social mentions | Workarounds, frustrations, advocates | Monthly |
| User research | Interviews of adopters, non-adopters and churned customers, usability tests, diary studies | Why they use it, ignore it or leave; small samples | Per study, after each launch |
| Pricing data | Discount levels, plan mix, upgrade and downgrade flows (from `price`) | Whether value holds at the price | Monthly |
| Partners and prescribers | Their feedback on the product and on their customers | A view across many customers; filtered by their interest | Quarterly |
| Field teams | Seller confidence surveys, enablement feedback | Whether the message and assets work in the room | After each major launch |
| Financial metrics in pairs | Net with gross retention, acquisition cost with its paid version, revenue with cash, registered with active | Where the business breaks; each number lies alone | Monthly |
| Decision log | Decisions taken, their evidence, what was reallocated | Whether the loop closes | Monthly |
| Feedback returned | What contributors learnt about the fate of their feedback | Whether the flow will continue | Each cycle |

Weight every request by the revenue behind it, and settle a sensitive point with two sources of different kinds.

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **CRM**: deal notes, loss reasons, requests linked to accounts and their revenue.
- **Call recordings**: verbatims by problem, segment and seat, with provenance.
- **Support tool**: tickets by tag, segment and plan; trends over time.
- **Analytics**: the North Star and its pairs, cohorts, experiment results.
- **Billing**: revenue and retention, to reconcile metrics with cash.
- **Docs and wiki**: the experiment archive, decision logs, past syntheses, review minutes.
- **Web search**: public reviews and community threads.

Each verbatim keeps its provenance (who, when, which account, what they did next); one without it is an anecdote.

## Deliverable

Fill [templates/evidence-loop.md](../templates/evidence-loop.md): North Star and indicator tree, metric pairs, test charter, diagnosis and lever, reallocation thresholds per major bet, verbatim pipeline and monthly synthesis.

## Checks

Red flags: the review opens on last month's revenue; no metric ever retired; nobody can cite a decision changed by the dashboard; thresholds written after the fact; numbers always shown alone. Count artefacts, not intentions: leading indicator at the top of the review, no metric without its pair, a written rule to settle disagreements, stop thresholds set in advance.

## Next command

- Thresholds exist but nobody owns them: name one owner per threshold in the owners list of `PROJECT.md`, then the review is the review gate (`rocket review`).
- The North Star is activation-shaped and undefined: `rocket land`.
- Feedback points at a roadmap change: `rocket invest`.
