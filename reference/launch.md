# launch: Orchestrate the Launch (discipline 07)

"Ready to ship is not ready for market." The word "launch" hides a trap: it fuses three events into one. A release makes the thing available (the flag is on); a launch makes it known (the market hears it); a landing makes it adopted (customers use it, their behaviour changes, and it shows in revenue or retention). Release is engineering. Launch is marketing. Land is the only one that pays, and almost nobody owns it. Launch-day metrics (impressions, press pickups, webinar sign-ups, sign-ups) rise on demand and do not say whether one customer changed behaviour; take them off the dashboards. If you cannot bill the thing, you paid to build it, paid to announce it, then gave it away.

## Run it when

A release is coming, a launch needs a tier, Sales or support were not ready last time, a launch did not land, a catch-up is needed for a launch already under way with no upstream work, or the audit scored `launch` at 0 or 1.

## Context needed

From `PMM.md` and `PROJECT.md` (on a topic, the request alone: assume the tier and the date from it and name them): product, segments, routes, positioning, prices, constraints, D0, the tier (proposed at init, frozen at the offer gate), the decision roles. Plus, for this launch: what ships, when, for whom, whether it touches offer, price or entitlements, and what positioning and message exist (the offer gate deliverable when there is one). If positioning is missing, the launch brief carries it as a hypothesis and `position` is recommended.

## Reflex question

On a project, ask the question of the stage the project stands at ([journey.md](journey.md)). On a topic worked alone, ask: which decision does this serve, who takes it, and what evidence does it rest on?

## The starting tool: the Launch Plan

Four passes: tier, arm the inside, assign roles, engineer the landing. In formal launch and readiness workflows, the skill produces framing documents (launch brief, tier, readiness, go / no-go criteria, work-back) and the controlled Feature Bible structure (sections, owners, due days relative to D0). The owners are accountable for content and approval. When explicitly asked, the skill may also write complete **draft** FAQs, pitches, objection answers, demos, sequences and page copy grounded in approved facts. These drafts never become approved or live merely because they were generated; `challenge` can review them.

### 1. Tier, effort proportional to impact

- **Tier 1**: a flagship that moves the P&L, rare (full orchestration, leadership support, press; six to eight weeks of preparation).
- **Tier 2**: a significant capability for a real segment (enablement and targeted campaign; two to four weeks).
- **Tier 3**: the continuous flow of improvements (changelog line and in-app note; under a week), kept on a one-page release record.

A batch only proposes a tier: it is frozen when the person the decision roles name validates it. Default is Tier 2; no P&L case, no Tier 1: when the criteria point to Tier 1 and the worth-it test has not cleared, propose Tier 2 and say what would lift it (the announcement of a purchase is the exception, [objects.md](objects.md)). Inflation wears out the loud voice and exhausts the team manufacturing urgency for the trivial; a higher tier means a bigger result, not a longer checklist. A useful personal threshold: more than one launch in five in Tier 1 means an orchestra paid to play changelog lines. Tiering also answers the "no capacity" objection: it is a budget decision. To propose a tier, cross novelty (innovative or catching up with the market) with the objective (conquest, adoption, retention). On a project, the tier proposed at init is frozen at the offer gate; `launch` reads it. If the project skipped stage 4, `launch` freezes it in the launch brief and the go / no-go says so.

### 2. Arm the inside before speaking outside

Sales can pitch with a talk track and objection handling; support has the documentation before the tickets; CS has a rollout plan for the accounts that matter; partners can carry the message. Without a sales team, the inside to prepare is the in-product surface, the help centre, the onboarding sequence and whoever answers tickets: a five-hundred-person self-serve company has plenty of people and still no one to brief. Each "no" blocks the announcement and may move the date. The announcement is the reward for internal readiness. Arming the inside is paying your share of the contract with co-investors; a launch not briefed is paid for at the next launch.

Non-marketing readiness to check too: legal (terms, personal data), self-serve ordering and billing, cancellation, data. And the question playbooks forget: **can we bill?** The plan exists in the billing tool, the meter counts the chosen unit, a seller can quote it, the line appears on a real invoice: test end to end.

### 3. Assign roles, with one owner

A launch is a relay: the baton drops at the handovers. One named owner of the landing, recorded in the owners list of `PROJECT.md`; warning sign: "a committee". At a hundred people, it is three people for six hats and one hat on nobody: assign legs of the relay rather than departments, and one person holding two legs makes the seam invisible. A launch date is a wish; a readiness gate is a decision. If the date cannot move (trade show, regulator, commitment), ship on the date as a Tier 3 and keep the orchestration for when the inside is armed.

### 4. Engineer the landing

A falsifiable definition, written before: "it has landed when X % of [segment] does [behaviour] within [time], which moves [retention or revenue metric]". "Drive adoption" is not a definition. Then the mechanics that produce that number (onboarding, in-product nudge, first-value moment), the instrumentation to know at day 30, and the adoption loop (how one user brings the next; a launch with no adoption loop is a bucket with no bottom). Measurement rules: one event, a defined denominator, a fixed window; distinguish adoption (first use), activation (repeated use) and deep use, and aim for activation; if the metric cannot be instrumented, choose a proxy before launch. The definition takes twenty minutes to write and a week to argue about.

## The beta, designed as an experiment

A beta not designed as an experiment produces goodwill and no evidence. Write it before recruiting anyone:

- **Objectives**, three at most, each a question the launch needs answered: value, usability, acceptance of the planned price, the message.
- **Participants**: accounts that match the ICP, plus a few edge cases, and both enthusiasts and sceptics. A beta of fans measures affection.
- **Phases**, each a row of the phasing table with entry and exit criteria: closed alpha (internal and a handful of friendly accounts), closed beta (ICP accounts), then open beta or early access if the tier needs it.
- **A give-and-get agreement**, in writing: what participants receive (early access, a price commitment set by the revenue owner) and what they give (feedback at a set rhythm, a survey, consideration as a reference).
- **Measures**: activation, recurring use, satisfaction, stated acceptance of the price (a statement, not a purchase), blocking bugs by severity.
- **Free or paid, decided by what must be learnt.** When the main doubt is whether they will buy, the beta is paid, or converts to paid on a date participants know from the start: free use answers usability and value, not purchase. Participants know whether and when they will pay, what support they get, and what happens to their access and data at the end.
- **Who is not in it**: where the numbers allow, a comparable group that does not get the object, so the review can read a difference and not only a level.
- **Exit criteria written before the first participant joins**, thresholds set by the team or from past betas. A criterion written after the results describes them.

What the beta produces feeds the Feature Bible and the offer: message adjustments, the price note, the FAQ, graded proof and references, product fixes.

## The seven launch decisions (a Monday-morning tool)

Written before the release: target, value sentence, channel, price, single KPI, success threshold, test duration.

## Review dates

Set the review dates in the launch brief, with their owner and the threshold each will read; D+30, D+60 and D+90 are the usual marks, and the team gives the dates. The review itself is the review gate (`rocket review`): actual against threshold, verdict scale, iterate, pivot, maintain or sunset, and what the co-investor received (if it is a link to the blog post, you defaulted on a debt).

## Enablement: what to frame

The skill frames enablement; the enablement owner and teams review and approve its assets, and may ask the skill to draft complete versions. For each audience (sellers, support, CS, partners, in-product), the framing says what they must be able to do on D0, which format carries it, who produces it, from which Feature Bible section, by which day. Enablement must make a seller effective from the first customer conversation, not just informed, and reinforce over time (without reminders, most is forgotten within weeks). Formats to choose from, for their owners to write: the internal launch note (what it is, why it matters, how it works, who has access, where, where to ask questions; who we target and what they gain, not the feature list); the enablement one-pager, not a launch story (where to find the feature, price, what it changes, short pitch, table audience x what they gain x sentence to say, demo in a few clicks, what not to promise, availability); tiered enablement (what everyone must know, then how it works and is configured). Measure enablement in two steps: leading indicators (seller confidence before and after), then win rate and influenced pipeline. Pilot a sales asset with two or three sellers before rolling it out.

Other practices: decouple production release, customer launch and market launch (soft then hard launch); sequence the audience (first the customers who missed the feature, then those who left for that reason, then prescribers); launch a path to value, not a feature list; never launch a demo. For the installed base, a customer discovering a capability is a new user of that capability.

## Full mechanics

For a Tier 1, load [launch-bible.md](launch-bible.md). A Tier 2 needs only the templates, even when the launch is a catch-up (the catch-up form of the audit is in [audit.md](audit.md)): the Feature Bible template says which sections a light Feature Bible keeps, and the launch plan carries the work-back and the go / no-go criteria. On a project, the go / no-go itself is the gate of stage 5 ([readiness.md](readiness.md)).

## Cover everything

Readiness spans every function, not only Marketing and Sales. Walk this list at T-4, T-2, T-1 and at the go / no-go; each line is green (ready, with its evidence), amber (not ready, with a named owner and a fix date before it is needed), red (blocks the announcement) or not applicable (say why).

| Function | What must be true before the announcement | Evidence that it is true |
|---|---|---|
| Product and engineering | Release date, rollout plan (share, segments, countries) and rollback plan with its trigger, flags, known bugs triaged, demo environment and accounts, product documentation | The rollout plan and a demo run end to end |
| Data | Events instrumented and verified firing, a defined denominator and window, a baseline measured before release, a dashboard | The events seen in a test account, the baseline figure, the dashboard link |
| Billing and finance | The plan or add-on exists in the billing tool, the meter counts the unit, proration and credits work, revenue recognition and tax are settled | A real test invoice with the new line |
| Revenue operations | Product and price book in the CRM, quote tool, CRM fields, discount rules, territories, compensation and incentives on the new item | A quote produced by a seller |
| Legal and compliance | Terms, data processing, claims review, sector rules, accessibility, trademark on the displayed name | Written validation, dated |
| Security | Security review, trust page and questionnaire answers updated | The updated answers |
| Sales | Talk track, demo script, objection bank, qualification questions, battlecards written by Sales enablement from the frame of `compete` (part 2 of the battlecard file) ready, training done | Two or three sellers piloted the pitch |
| Support | Help articles, macros, tags, escalation path, staffing for the expected volume, internal FAQ | Articles published, tag live |
| Customer success | Accounts that matter listed, rollout or migration plan, success plays, renewal impact | The account list with owners |
| Partners and prescribers | One-page sheet, training, margin and portal updated, what never to promise | Partners briefed, questions answered |
| Marketing | Pages, pricing page if the offer changes, emails, ads, search, press, events, social, analyst briefings, customer references, the date checked against other company announcements | Assets signed off for the promise by the PMM |
| In-product | Announcement, tour, empty states, tooltips, release notes, entitlements gated by plan | Seen in a test account for each plan |
| Internal | Launch note, all-hands moment, questions channel, leadership summary if the offer changes, day-0 runbook and war room with people who can decide | Note sent before day 0, runbook rehearsed |
| Existing customers | Who is told first, migration notice, grandfathering, beta participants thanked and converted | The sequence and its dates |
| Localisation | Languages, countries, local legal mentions | Each market checked |
| The landing | Falsifiable definition, threshold, owner, review dates at 30, 60, 90 days | Written in the launch brief |

After day 0, watch: adoption against the threshold, activation and repeat use, tickets on the feature, sellers' use of the assets and their confidence, win rate and cycle where the feature is pitched, churn or contraction among those who tried it, questions the Feature Bible did not answer.

## Data to pull (connectors and files)

If the matching connector or file is available, pull it before asking:
- **CRM**: product and price book entries, opportunities carrying the new item, pipeline influenced after day 0.
- **Billing**: the plan present, a test invoice, first real invoices with the new line.
- **Analytics**: events firing, the adoption dashboard, baseline before release.
- **Support tool**: tags created, ticket volume and topics after day 0.
- **Docs and wiki**: specs, release notes, positioning and messaging, any existing Feature Bible to refresh rather than rewrite.
- **Call recordings**: how sellers pitch it after day 0, the first objections.
- **Web search**: rivals' launches in the same window, coverage after the announcement.

"Ready" is settled by evidence, not by a yes in a meeting: a test invoice, a seller's recorded pitch, a published article.

## Deliverable

Fill [templates/launch-plan.md](../templates/launch-plan.md): launch brief and seven decisions, tier, phasing and beta plan, landing definition, inside-first readiness, assets by tier with their owners, work-back, go / no-go criteria and day-0 runbook, review dates. For a Tier 1 or 2, add the Feature Bible structure, [templates/launch-bible.md](../templates/launch-bible.md): sections, owners, due days, status. Asset lines go into `plan.md` with their owner.

## Checks

Red flags: no tiers; Sales finds out about the launch from the blog; the date never moved; billing not checked; no rollback plan; beta exit criteria written after the beta; the owner of the landing is the author of the announcement.

## Next command

- The landing needs demand behind it: `rocket demand`. A landing needs a runway.
- Adoption plateaus after launch: `rocket land`.
- The day-30 review needs a decision rule: `rocket loop`.
- The plan lines that serve the go / no-go are done: `rocket readiness` assembles it.
