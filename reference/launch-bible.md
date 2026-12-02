# Launch mechanics and the Feature Bible

The full mechanics of a launch, from framing to review. A starting tool: adapt names of bodies, lead times and teams to the context. Loaded by `launch` for a Tier 1; a Tier 2, catch-up included, needs only the templates, and the audit's catch-up form is in `audit.md`. The skill produces the framing and the Feature Bible's structure; the teams own the Feature Bible's content and approve it, and may ask the skill for a draft of a section.

## Principles

1. The PMM enters at discovery, not at release.
2. Tiering is blocking: proposed at init, frozen at the offer gate, written in the launch brief. No tier, no production. One Tier 1 at a time per PMM.
3. One feature, one Feature Bible. It is the single handover artefact: execution teams adapt from the Feature Bible, never from a conversation. What is not in the Feature Bible is not in the message.
4. The PM signs the solution, the PMM signs going to market, Marketing sets the announcement date inside the window the go opens. An object profile can name others ([objects.md](objects.md)): the announcement of a purchase belongs to whoever leads it.
5. The adoption threshold is written before the announcement. The PM brings a quantified adoption hypothesis, the PMM confronts it with the market, Data certifies the measurement, product leadership sets the threshold. No instrumentation, no threshold; no threshold, no Tier 1.
6. The PMM owns the promise. Marketing owns the vehicle, partnerships the relationship, the revenue team price and entitlements. If an asset contains a promise, the PMM signs it; if it contains only a mechanism, a format, a price or a calendar, they do not.
7. The PMM equips; teams execute in their own way and calendar.

## The gates in the product cycle

On a project these are the gates of the journey ([journey.md](journey.md)), each ruled by the file of its stage.

| Gate | What the PMM brings | What they sign |
|---|---|---|
| Business case | Market and customer insight, the field of alternatives, an order of magnitude of the potential, constraints, a first tier proposal | Nothing, they recommend: pursue, reshape, park or stop |
| The path, then the offer | The market side of the path (build, buy, partner) and its investment line; then positioning, route, place in the offer and revenue, options compared, tier frozen, launch brief, offer or price impact flagged to the revenue owner | Launch brief signed by PM and PMM; price signed by the revenue owner |
| Go / no-go | Framing documents, Feature Bible structure with owners, signed readiness checklist (legal, support, partners, marketing, data, billing), adoption threshold set | Go / no-go to market |
| Review | Adoption read with Data, field feedback, message gaps | Recommendation: scale, iterate, pivot, maintain, sunset |

An initiative arriving after the offer gate with no tier takes the tier proposed at `init`, held as proposed until the launch brief is signed, and frozen before the go: a frozen tier is a criterion of the go / no-go. A tier frozen after the go is written where the tier stands (the scope of `PROJECT.md`, the launch brief, the header of the plan) and in a dated line of the go / no-go's "Revisions"; the go itself is not reopened. Lack of a tier creates no urgency.

## Tiering

| Tier | Definition | Criteria (at least two) | Preparation | Assets |
|---|---|---|---|---|
| 1 | Major launch | New value or new module; impact on offer, price or entitlements; distribution through a network or partner; an argument against a free alternative | 6 to 8 weeks | Full Feature Bible (control block and all sections that apply), in-app, partner sheet, objection bank, master FAQ, activation sequences, review, leadership summary if the offer changes |
| 2 | Significant improvement | Visible improvement of an existing feature; a targeted segment or channel; no price impact | 2 to 4 weeks | Light Feature Bible (control block, identity, promise, language, FAQ, objections, anti-scope, internal note, threshold), in-app, internal announcement |
| 3 | Minor improvement | One-off addition or fix; no new message; no dedicated enablement | Under a week | Release notes, in-app if needed |

The tier is proposed by the PMM at init, frozen at the offer gate (or in the launch brief if the project skips stage 4), validated by whoever the decision roles of `PROJECT.md` name. A PM and PMM disagreement on the tier goes to product leadership. Durations are orders of magnitude to fit to the team.

## Launch brief (one page, started at the offer gate, signed by PM and PMM)

Feature, target segment, channels, tier, PMM owner. One-sentence promise and public anti-scope. Value hypothesis and available evidence, qualified. The PM's quantified adoption hypothesis and measurement method. Offer, price, entitlements impact (yes or no, decision expected and date). Prerequisites: legal, support, data, partners, marketing. Work-back by tier. Risks and blind spots. Template: [templates/launch-plan.md](../templates/launch-plan.md).

## Tier 1 work-back (PMM owner's load)

0 = none, 1 = low, 2 = significant, 3 = dominant activity of the week.

| Activity | T-8 | T-7 | T-6 | T-5 | T-4 | T-3 | T-2 | T-1 | D0 | D+30 | D+60 | D+90 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Evidence and insight: insight, verbatims, targeted win/loss | 3 | 3 | 2 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Offer and message: positioning, messaging, reference sheet, anti-scope | 2 | 3 | 3 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Offer and message: market translation of offer decisions | 0 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Readiness and assets: tiering, brief, timeline, cockpit, checklist | 2 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 2 | 0 | 0 | 0 |
| Readiness and assets: Feature Bible | 0 | 0 | 1 | 3 | 3 | 2 | 1 | 0 | 0 | 0 | 0 | 0 |
| Readiness and assets: legal validation | 1 | 0 | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| Readiness and assets: beta plan, exit criteria, beta readout | 1 | 2 | 2 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| Readiness and assets: internal enablement | 0 | 0 | 0 | 0 | 1 | 2 | 3 | 3 | 1 | 0 | 0 | 0 |
| Readiness and assets: in-app and activation briefs | 0 | 0 | 0 | 1 | 1 | 2 | 2 | 2 | 1 | 0 | 0 | 0 |
| Readiness and assets: marketing asset briefs and sign-off | 0 | 0 | 0 | 1 | 2 | 2 | 2 | 1 | 1 | 0 | 0 | 0 |
| Adoption and review: adoption threshold, tracking, reviews | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 2 | 3 | 2 | 2 |
| Adoption and review: feedback loop and iterations | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 2 | 2 | 2 |

Tier 2: compress, light Feature Bible. Tier 3: release notes and in-app only, recorded on a one-page release record (the control block and the identity sheet). During a Tier 1, the readiness and assets work rises above half of the owner's time.

## When each discipline should happen before a launch

The ideal timing of each discipline relative to the beta and D0 is in [audit.md](audit.md), Step 3. Key message: all the work of stages 1 to 4 precedes the beta, otherwise the beta produces no usable evidence.

## The Feature Bible structure

For a formal readiness workflow, the skill sets up and maintains the Feature Bible's controlled structure: a control block, then twenty-two sections in reading order (identity sheet, promise and positioning, evidence, language, offer policy, pitches, master FAQ, objection bank, qualification questions, public anti-scope and known limits, demo script and proposal block, distribution and journey, partner sheet, internal launch note, activation sequences, customer success, support, escalation path, adoption threshold, measurement operations, blind spots, sources and systems of record), each with what it must hold, the framing document it is built from, its owner, its due day relative to D0 and its status. Sections with no owner, or due after the go / no-go, are flagged in the go / no-go. Owners remain accountable for approving the content. On request, the skill can draft the actual sections or downstream assets from approved evidence, clearly marked draft, and `challenge` can review them against the promise, the lexicon and the anti-scope. No draft is automatically promoted to approved or live. Template: [templates/launch-bible.md](../templates/launch-bible.md).

The structure also sets the order of the launch narrative, which its owner writes from the messaging house before any asset: the change in the world (why now), the problem in the customer's words, the old way and why it fails, the new way (the idea before the product), the product, the proof, the call to action for each audience. An asset that opens on the product skipped the first four steps.

The **control block** opens the Feature Bible and is pure framing: the decision the launch carries out and the customer problem, the segment targeted and those excluded, what the launch must produce (a link to the business case and the investment line), the go / no-go criteria and their status, the landing definition and threshold, the next review. A team that reads only this block knows why the launch exists and what will be measured.

What the Feature Bible covers beyond the message, each part written by the function that answers for it:

- **The offer policy** (the revenue owner): packages, inclusions and exclusions, eligibility, the price book, discounts and who approves them, trials and promotions, migration and grandfathering, refund and renewal, the billing system that is the source, the effective date. The skill frames what the section must answer; it never writes a price, a discount or a term.
- **Distribution and journey**: channels, product surfaces and the installed base, lead routing and handover to Sales, the journey from discovery to expansion with the friction at each step, the communications calendar.
- **Customer success and support**: success milestones and health signals; runbooks, the billing FAQ, upgrade, downgrade and refund flows.
- **Measurement operations** (with the Data owner): event names, CRM fields, billing references, attribution rules, dashboards, and who reconciles the forecast with actuals. The skill lists what must be defined; the definitions are theirs.

The Feature Bible stays the single source of truth under six rules. One link, pinned where the teams work, and no copies. Each section shows its owner and its last-updated date. Each version carries a status (draft, validated, approved, live, superseded) and its last approval; nobody works from a version that is not approved or live. A figure or a term that lives in a system of record (the price, the contract terms, a forecast) is linked, never copied: a stale copy of a price is how a wrong quote reaches a customer. Any change to the message, the offer or the scope is a new version, entered in the decisions log with its evidence, who approved it, its effective date, the teams notified and its consequence. After D0 a monthly review reads the measures against the gates' assumptions, the objections and the feedback that repeats, sends its findings to the review gate, and versions the Feature Bible when the message or the offer moves. A decision or a reading that changes what is sold or to whom (a sunset, a pivot, an iterate, a hold at the first reading, an expand to the next phase, a scale) makes a new version the same day: the sections concerned updated (not only the title or the header: a notice at the top says what changed and what not to do any more, and every section the decision touches is updated, marked withdrawn, or marked to refresh with its owner), the version "draft" until its owner approves it, the previous one marked superseded at its top. The previous approved or live version is kept as `launch-bible-v<n>.md`, never overwritten. A decision that changes neither (a maintain, an expand already described by the current version) adds a dated line to the decisions log, with no new version. An approved version becomes "live" on D0, or on the day its change takes effect, by a dated line in the decisions log. Statuses go in the status column and the version line, never in a section title. A version is "approved" or "live" only when every section the tier keeps is validated by its owner and the Feature Bible owner approved the whole, by name and date; otherwise it stays "validated" or "draft", and the go / no-go reads it. A reading by team (sales, support, CS, marketing, partners, internal) says what changes for that team, what it must do by when, and which sections to read, so nobody has to read everything; the skill can fill it, since it names actions and owners, not content.

### Variant: the catch-up audit (outside a project)

On a project, the audit's catch-up form is in `audit.md` and keeps three parts; what follows is the full report, for a launch worked outside a project.

When a launch arrives with no upstream PMM work (D0 within about eight weeks, upstream disciplines at 1 or less), the audit takes this form. It serves three purposes, in this order: show what should have been done (the 12 disciplines, their ideal timing, their real state), show the consequences of their absence, list everything left to do. Structure: executive summary (blocking decisions, actions listed, P0 actions before day 0); what we know to date (product facts with source and status, contradictions to close, customer proof, usable or unusable market markers); part A by discipline (objective, ideal timing, real state, expected deliverables, key questions, what was done, consequence); part B diagnosis and opportunity cost; part C blocking decisions, prioritised actions by discipline and channel, KPIs and thresholds, calendar from day 0 to the next decision; appendices (provisional language, objections, blind spots, sources).

How to run it:

- **Qualify from the first page.** Every claim is classed fact (sourced), hypothesis or opinion, every quote on the evidence scale. State the causal principle early: you cannot launch well what you have not shaped, nor shape what you have not understood.
- **List the contradictions first.** The same data point often takes several values across documents: the scope or horizon of the feature, the size of the beta population, the denominator of a conversion objective. Each looks minor, and each is amplified by support, the sales deck and any partner network. Harmonising the product description is then a blocking decision, not a copy edit.
- **Separate proof of the need from proof of value.** A corpus can prove the need with real verbatims from two kinds of sources and contain no verbatim on perceived value or willingness to pay. Say so: no pricing decision can rest on it. Market markers without a primary source are sourced or removed before any external use; a missing competitor teardown is stated.
- **Part A, one row per discipline**: ideal timing (see "When each discipline should happen"), expected deliverables, real state (done, partial, not done), consequence of absence. Consequences that recur: the feature asserted to be "a market basic" with no teardown, while that claim drives the packaging; targeting not settled by evidence; several descriptions of the product in circulation; a partner commitment suffered as a constraint instead of designed as a parameter; an offer decision reaching leadership with qualitative, unpriced options; one or two weeks of preparation for a launch that needs six to eight; no definition of an activated customer and no subscription path; a beta with no learning objectives or instrumentation.
- **Part B, the diagnosis**: each consequence tied to the disciplines at fault, a business risk and a severity (critical, high, medium). Add the opportunity cost as a labelled opinion, for example a feature meant to justify paying beyond the basics risks being perceived as free, so worthless.
- **Part C, blocking decisions first**, all P0 before production. The ones that come back most often: write any partner or network commitment (scope, duration, population, conditions); settle the offer model with a costed decision note (see `price`); harmonise the product description; set the KPIs and thresholds that will decide monetisation and instrument them before day 0.
- **Then the actions**, by stage and by channel (the problem and the case, the offer, readiness, internal enablement, direct sales, partners and prescribers, support and CS, website, in-app), each with deliverable, priority (P0 before production, P1 day 0 to day 30, P2 day 30 to day 90, P3 until the next decision) and suggested owner.
- **Then the flows** to design, each with tracked event, triggered message, owner and KPI: eligibility, first contact, first act of value, deepening, recurring use, conversion to an adjacent offer, expansion, monetisation if it is conditional.
- **Then the measure**, by level, thresholds written as hypotheses before day 0: adoption, activation, recurring use (often the threshold that decides monetisation), deepening, satisfaction, conversion to adjacent offers, attributed revenue, support tickets on the feature's known gaps. Undeduplicated ticket volumes are upper bounds, never KPIs; a thinly filled CRM allows no statistical reading.
- **Then the owners and the calendar**: one named owner per decision and deliverable in `PROJECT.md`, rituals (weekly launch review until day 30, monthly adoption review with a decision log, quarterly portfolio review with one decision per review), and a work-back from the blocking decisions to day 0, day 7, day 30, day 90 and the next decision. If the P0s do not hold, the PMM opinion is usually to limit day 0 to the beta base and pilot partners rather than launch with no flows and no harmonised message.
- **Appendices**: the language rules to set (forbidden words in external materials, typically "free", "offered", "guaranteed", "complete", "beta", any roadmap date, and their replacements such as "included in your subscription" or "at no extra cost until [date]"); the objections the field will meet, listed for their owners to answer; blind spots and hypotheses; sources; a one-page summary for leadership.

What a catch-up teaches, and what to say to leadership: a beta not designed as an experiment does not produce the evidence a monetisation decision needs; an offer choice made by eliminating short-term risks rather than by value anchors a bad price for a long time; "basic" contradictions are blocking because the field amplifies them; a PMM arriving late makes the diagnosis useful by structuring it by discipline, qualifying each claim and turning what is left into blocking decisions and prioritised plan lines with an owner.

### Companion formats

Formats the owners may use. The skill frames them (purpose, owner, due day, Feature Bible section they draw on); it writes the framing ones, the marketing handover one-pager, the go-to-market page and the register, and drafts the others when their owner asks.

- **The single enablement deck** of a Tier 1 (distinct from the strategic Feature Bible): how it works, what the product does not do, limitations and default rules, discovery questions, which pillar this prospect is sensitive to; segmentation by the customer's current situation (one offer per type of current alternative); eligibility criteria with their reason; persona fit (strong, medium to confirm by pilot, weak); sales process by step with owner.
- **The marketing handover one-pager**: context; objective with a single KPI (today and target); audience; message; caveats. The PMM fills phase, timing and target and proposes channels; performance marketing validates and prioritises; the content team recommends formats, quantities and owners.
- **The go-to-market page per launch**: identity (novelty, type, objective, module, targets, one-line positioning, price, production date); communication dates by audience (network, press, public, internal); value and context; impact (visibility, level of disruption, change management); messages, competition and objections; objectives and key results at day 30 and day 90; green lights by team; risks and trade-offs. Avoid key results still empty on production day. Sequence the audience: first customers who missed the feature, then those who left for that reason, then prescribers. The launch is not over on day 0.
- **The 360 roll-out plan** of a feature over a quarter: use cases and results on each side for a two-sided product, timeline by stream (product by segment, PMM, go-to-market, sales training, growth, brand), activation and engagement tracking by segment.
- **The roadmap sheet with three reading levels**: for the customer (pitch, pains lived, what it changes, a verbatim labelled real), for sales and the network (status, one sentence per persona, objection, what not to promise; on an item not delivered, start with "do not commit to a date"), for leadership (impact, strategic reading, blind spot). Group items by customer intent, not by team or chronology. Useful communication statuses: available, committed, intention, hypothesis; never present an ambition as available.
- **The register of go-to-market documents**: owner, review date, events that trigger an update.

## Full readiness

Beyond enablement, a readiness checklist covers six families: marketing, sales, support, product, legal (terms, personal data), administrative (can the customer order, pay and be billed on their own? can they cancel?). Billing is tested end to end: can we really bill? Typical phasing: pilot, progressive rollout, general availability.

## Go / no-go and day 0

Use the checklist and the criteria written before for the decider named in `PROJECT.md`. The PMM owner normally communicates the decision. Record who communicated it only when the user reports that information. Each readiness line reads green, amber or red: any red delays the announcement; an amber passes only with a named owner and a date. A no-go is written, reasoned, with a review date. It does not block the technical release; it blocks the announcement and enablement.

Day 0 runs from a runbook written and rehearsed the day before, hour by hour, each action with its owner and channel: final checks and the flag, the release, the internal announcement before any customer hears, customers, then press, social and community, the first metrics check and issue triage, the recap to the company. A war room channel holds the people who can decide, and the rollback trigger is written: which signal turns the flag off, and who pulls it. On day 0: Feature Bible sections due by D0 validated by their owners, in-app in place, teams equipped within the tier's lead time. The internal announcement says whom we target and what we gain, not the feature list.

## Launch review

The review at the dates set in the brief is the review decision ([review.md](review.md), file `decision-review.md`): adoption against threshold, message gaps, field feedback, questions the Feature Bible did not answer, and a scale, iterate, pivot, maintain or sunset recommendation. It feeds the message reference, the roadmap and, if what follows is structural, a decision note.

## Production plan

The production plan of a launch is the project's `plan.md` ([templates/plan.md](../templates/plan.md)), written by `audit` and updated by every command: one line per deliverable with ID, stage and discipline, type (framing or asset), priority, due day, PMM role, actors, owner, status. The tier decides which asset lines enter it. Lines with no owner are settled in the owners list of `PROJECT.md`.
