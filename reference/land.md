# land: Land the First Value (discipline 09)

"Nothing has landed until a customer gets the value." Acquisition is not activation. The number of users acquired does not predict how many you keep; what predicts retention is activation: does a new user quickly reach the product's first real moment of value? Activation sets the ceiling: each customer's lifetime value is capped at the moment they reach value, or not. The two motions leak in different places (assisted sales activates better, product-led retains better afterwards): activation is work to do whatever the motion. Make new customers succeed fast and know your activation metric as a number. What comes after first value, retention and expansion, is `expand`.

## Run it when

Many sign-ups or leads but little first use, a shipped feature is not adopted, time to first value is long or unknown, existing customers ignore a new capability, or the audit scored `land` at 0 or 1.

## Context needed

From PMM.md: product, motion, value metric, activation metrics on hand. Plus access to usage data or at least the onboarding steps. If data is thin, forty customers make a cohort read by hand; say what is estimated.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: the First-Value Path

The bottom of the Value Ladder: find the first rung, build the path to it, keep the rhythm after D0.

### 1. Find the activation metric, do not guess it

Define "retained" first. Split new users into retained and churned, compare their actions in the first days, and keep the early action with the widest gap, provided it is a real moment of value (not a guided-tour click or a profile field). Confirm with heavy users and by watching sessions of churned users (a step attempted and failed, or never found). State it as a measurable behaviour and track the share of new users who reach it.

A demanding bar can give a low rate and be healthier than a high rate counting trivial actions; but an event almost nobody reaches is not viable. If no action separates the groups, the problem is product-market fit, not onboarding. Milestone markers: setup, first moment of value, habit, and in a collaborative product the team invitation (the activation unit is then the account; a lone champion is a false positive). The value moment must belong to the user, not to chance, or it cannot be instrumented. The only acquisition cost worth quoting: acquisition spend divided by the number of new users who reached the first rung.

### 2. Build the path and attack the biggest drop

Map every step from onboarding to activation with its completion rate; the aggregate lies, the leak is almost always concentrated on one step. Fix the worst transition first, by removing friction rather than adding a feature, then re-measure. Adapt help to the distance: near-instant value, remove everything between sign-up and the value moment; long and complex setup, a human walks the customer to value. Friction can be strategic if its effect on retention is proven; prefer behavioural triggers to calendar reminders and micro-nudges to heavy tutorials.

Redo this move on existing customers: a customer discovering a new capability is a new user of it, with its own first rung and its own biggest drop. Almost every company measures the first case, almost none the second, which is why unused features stay unused.

A launch is a peak; adoption needs a rhythm. Plan the moments of the year after D0, prospects and existing customers apart, each tied to the step it moves (awareness, consideration, activation, adoption, monetisation, retention, advocacy) and to that step's metric: a proof wave of first results, a use-case series, the first improvement release told as the answer to feedback, a push to non-adopters, an upgrade offer to heavy users, a report drawn from usage data, the second iteration. The skill frames each moment (objective and metric, audience, owner, date, a control group held out when possible); its content belongs to its owners.

## A typical onboarding sequence (rewrite for each product)

Three themes: get acquainted (introduction when the relationship resumes after the sale, in-app welcome); use more (step-by-step guide, useful contacts, celebrate the first action, nudge the inactive, checkpoint); leave less (messages per feature, reactivating silent accounts, "how is it going?"). Each step has a reason, a channel, a trigger. Buying more is `expand`.

## PMM's role

In-app content (tour, tooltips, activation checklist, empty states, release notes), onboarding and activation sequences (executed by the lifecycle team), adoption thresholds set with the PM and Data, and negotiating from design time what will make a feature discoverable.

## Cover everything

Walk this list for new customers and for existing customers meeting a new capability; each line is covered, not applicable (say why), or a gap.

| Input or signal | What to look at | What it reveals | Cadence |
|---|---|---|---|
| Path completion | Each step from sign-up or signature to the value moment, with its completion rate | The biggest drop | Monthly |
| Time to first value | Median and spread, by segment and motion | Whether help must be a human or a screen | Monthly |
| Setup | Integrations connected, data imported, configuration done | Prerequisites that block value | Monthly |
| Team spread | Invitations sent and accepted, seats active against seats bought | Account activation, the lone champion as a false positive | Monthly |
| Habit | Frequency of the core action, weekly active use over the first weeks | Whether first value becomes routine | Monthly |
| New capability adoption | First use, repeat use and deep use of recent features among existing customers | Customers as new users of a capability | After each launch, at 30, 60, 90 days |
| Early-life support | Tickets in the first 30 days, onboarding call attendance, help article views | Friction the product does not show | Monthly |
| Churned users' sessions | Recordings or event trails of users who left early | The step attempted and failed, or never found | Quarterly |
| Lifecycle messages | Engagement with onboarding emails and in-app prompts, by trigger | Which nudges move behaviour | Monthly |
| Trial and free plan | Trial or free-to-paid conversion, reverse trial results, limit hits before upgrade | Whether value is reached before the paywall | Monthly |

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **Analytics** (for example Amplitude or Mixpanel): event funnels, cohorts, feature adoption, time to value.
- **Support tool**: early-life tickets.
- **Call recordings**: onboarding calls.
- **Docs and wiki**: onboarding playbooks, help centre, lifecycle message plans.

An activation metric is settled by usage data and by a second kind of source (sessions of churned users, interviews of heavy users).

## Deliverable

Fill the first-value part of [templates/value-ladder.md](../templates/value-ladder.md): definition of retained, activation metric and how it was found, path with completion per step and the biggest drop, the fix and its expected effect, onboarding sequence, moments after D0.

## Checks

Exercises: acquisition cost per activated user (if the metric counts end-of-tour events, redo it with a stricter bar); biggest-drop audit done twice, on sign-up and on a feature from last quarter, pricing each fix against what it brings.

## Next command

- Users reach value, and the question is now retention or expansion: `rocket expand`.
- The activation metric needs to drive decisions and budgets: `rocket loop`.
- The launch itself did not reach the market: `rocket launch`.
