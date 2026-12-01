# expand: Expand What Works (discipline 10)

"The money is in the customers you already have." First value is `land`; this is what follows: the customer who stays, uses more and pays more. Each customer's lifetime value is capped at the moment they reach value; expansion raises the ceiling. Build expansion into packaging instead of selling it at renewal.

Grow covers everything after the first sale, where most of the value lies: a signed contract is not a won customer. It is often handed to one team (customer success, growth, ops) as if it were a function. It is where product, sales, finance and leadership must read the same numbers and act together.

## Run it when

Churn rises, expansion depends on sales calls, net retention looks good while gross retention erodes, accounts sit near a plan limit, or the audit scored `expand` at 0 or 1.

## Context needed

From PMM.md: product, motion, value metric, retention and expansion by segment. Plus revenue movements from billing. If data is thin, forty customers make a cohort read by hand; say what is estimated.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: the Value Ladder

The ascent, from the first rung that `land` secured: design the ascent, watch the right gauge, answer each cause of churn.

### 3. Design the ascent in packaging, not in the upsell call

When the customer succeeds, does revenue rise by itself or does someone have to call? If expansion needs a call, it is a sales cost, not a product mechanism. Two ladders: by catalogue (land with one product or team, then the next product, seat or workflow as a step, not a separate sale) or by unit (the value metric rises with usage). Expansion triggers (usage thresholds, team growth, new use cases) and offers that capture them; usage signals that qualify an account for a sales conversation (product-qualified lead); a prompt as the plan limit approaches or when a premium action is attempted; a reverse trial (the full version first, the base plan after unless they pay) when value must be felt before the paywall. Bundles and annual commitments are packaging and price decisions: `rocket price`. Contribution is not ownership: when the step up is offered, its friction, and the point where value is already obvious are a Product decision and number; customer knowledge (which behaviours precede an upgrade, which hesitations precede churn) often comes from elsewhere, to fetch early.

### 4. Watch the right gauge: net retention by segment, fix the floor first

Net and gross retention side by side, by segment and customer size, never the average alone: an average can be carried by a few large accounts expanding while the core segment bleeds. A flattering net number built on a leaking gross number is a countdown. When net is healthy and gross weak, fix gross first. Net retention figures do not compare across companies (different cohort windows). Track the share of new revenue coming from existing customers and its direction: low and flat, you are on an acquisition treadmill. A rail that delivers access does not necessarily deliver users.

Read churn by cause (bad acquisition, failed activation, value erosion, champion departure) and type (suffered or chosen), not as an average percentage. A composite health score beats a login count. A feature switched on by default is tracked by its switch-off rate.

Each cause gets a planned response rather than a renewal-time rescue: declining usage triggers an at-risk playbook (outreach and help, owned by CS); occasional value gets habit loops (recurring reports, integration into tools used daily); value erosion gets a periodic value report showing the gain obtained, before the renewal conversation; and customers who left for a missing capability get a win-back when it ships, which the churn reasons make possible only if they were recorded.

## PMM's role

Expansion talk tracks (carried by CS and account managers), the retention and expansion thresholds set with the PM, Finance and Data, and the business reviews that show customers the value they obtained.

## Cover everything

Walk this list by segment and size; each line is covered, not applicable (say why), or a gap.

| Input or signal | What to look at | What it reveals | Cadence |
|---|---|---|---|
| Depth | Number of core features used, use of the value metric against plan limits | Room to expand, accounts near a limit | Monthly |
| Health score inputs | Value actions rather than logins, support load, sentiment, champion presence | Accounts at risk before the renewal | Monthly |
| Expansion triggers | Limits reached, new teams, new use cases, upgrades with and without a seller | Expansion designed into packaging, or sold by calls | Monthly |
| Contraction | Downgrades, inactive seats, seat reductions at renewal | Value erosion before churn | Quarterly |
| Churn by cause | Cancellation reasons, exit interviews, champion departure, failed payments, suffered or chosen | Which fix pays: acquisition, activation, value or relationship | Quarterly |
| Retention gauge | Net and gross retention by segment, size and cohort; share of new revenue from existing customers | The floor to fix first | Quarterly |
| Renewal pipeline | Upcoming renewals, risk notes, business reviews held | Where the next quarter's retention is decided | Monthly |
| Advocacy | References, reviews, referrals, customers willing to speak | Whether value is strong enough to be told | Quarterly |
| Satisfaction by stage | Survey scores and comments by lifecycle stage | Where the experience breaks, in customers' words | Quarterly |

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **Analytics** (for example Amplitude or Mixpanel): retention curves, depth of use, limit hits.
- **CRM**: expansion and renewal opportunities, revenue per account over time, churn and downgrade reasons, champion changes.
- **Billing**: revenue movements (new, expansion, contraction, churn), plan changes, failed payments.
- **Support tool**: cancellation requests and their reasons.
- **Call recordings**: renewal and cancellation conversations.

A churn reason is settled by two sources of different kinds (the recorded reason and a conversation, the usage trail and the billing event).

## Deliverable

Fill the ascent part of [templates/value-ladder.md](../templates/value-ladder.md): expansion design, net and gross retention by segment, churn by cause and its planned response.

## Next command

- Expansion should come from the unit, not a call: `rocket price`.
- The retention reading needs to drive decisions and budgets: `rocket loop`.
- Users do not reach first value in the first place: `rocket land`.
