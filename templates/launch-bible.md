# Feature Bible: [object], version [n]
<!-- rocket:template launch-bible -->

The structure of the single handover artefact of a launch (`rocket launch`). The skill writes this structure: which sections, who owns each, by which day relative to D0, built from which framing document. The owners own the content and approve it; on request the skill drafts a section for them, never approved by being drafted. Execution teams adapt from the Feature Bible, never from a conversation; what is not in the Feature Bible is not in the message. One link, pinned where the teams work, no copies. Versioned: any change to the message, the offer or the scope is a new version, logged below with who approved it and the teams that must act. After D0 the Feature Bible stays alive: it is reviewed each month until the project closes. Standard: `reference/launch-bible.md`.

Tier: · D0: · PMM owner: · Feature Bible owner (assembles and versions): · Version (a whole number: 1, 2, 3) and date: · Version status: [draft, validated, approved, live, superseded] · Last approval (by whom, date): · Link:

**Never a stale copy.** A figure or a term that lives in a system of record (the price, the contract terms, a forecast, a metric) is linked from the Feature Bible, not copied into it. A superseded version is marked as such at its top and points to the live one.

## Control block

Framing, filled by the skill from the decision files; nothing here is new content.

| Item | Content | Source (file and section) |
|---|---|---|
| The decision this launch carries out, and the customer problem | | Business case, offer decision |
| Target segment, segments excluded, territories | | Offer decision |
| What the launch must produce (the movement the case and the investment line named) | Link, not a copy | Business case, investment line |
| Go / no-go criteria and status | Link | Go / no-go |
| Landing definition and adoption threshold | | Launch brief |
| Next review date and its owner | | Launch brief, growth review |

## Sections

By tier: a Tier 1 keeps every section that applies; a Tier 2 keeps a light Feature Bible (the control block and sections 1, 2, 4, 7, 8, 10, 14 and 19); a Tier 3 keeps a one-page release record (the control block and section 1, with the release note and the in-app note linked), not the sections. Delete the rows the tier does not keep. A section's status says how far its content went (not started, drafting, validated by its owner); the version status above says whether the whole is a draft, validated, approved or live. A section the skill drafted is "drafting" until its owner validates it.

| # | Section | What it must hold (one line) | Built from | Owner | Due (relative to D0) | Status (not started, drafting, validated; to refresh or gap when assembled) | Last updated | Link |
|---|---|---|---|---|---|---|---|---|
| 1 | Identity sheet | Displayed name, descriptions in 25, 50 and 100 words, segment, channels, tier, version, date, PMM owner | Launch brief, positioning brief | | | | | |
| 2 | Promise and positioning | For whom, against what, what only we bring, one promise; the launch narrative in order: change in the world, problem in the customer's words, old way, new way, product, proof, call to action by audience | Positioning brief, messaging house, offer decision | | | | | |
| 3 | Evidence | Product facts, customer proof, market markers, each graded | Business case, positioning brief, win/loss | | | | | |
| 4 | Language | Authorised phrasings, forbidden words, claims approved and claims prohibited, sensitive terms, who owns each translation or local version | Messaging house, lexicon | | | | | |
| 5 | Offer policy | Packages, what is included and excluded, eligibility and entitlements; the price book (link), currency, tax, billed unit, term; discount rules and who approves them; trials and promotions; migration and grandfathering; refund and renewal rules; the billing system that is the source, the effective date, the date the price is next reviewed | Offer decision, pricing design, offer decision note | Revenue owner: | | | | |
| 6 | Pitches | 30-second and 2-minute pitches | Messaging house | | | | | |
| 7 | Master FAQ | Internal and external answers; for the announcement of a purchase, arranged by audience (customers and teams of both companies, partners, the market) | Launch brief, offer decision | | | | | |
| 8 | Objection bank | Objections with answer, proof and status | Battlecards, buying table | | | | | |
| 9 | Qualification questions | Who to pitch, who not to | Buying table | | | | | |
| 10 | Public anti-scope and known limits | What this version does not do, known limitations, what the roadmap does not include, conditions of availability | Launch brief, the PM's scope | | | | | |
| 11 | Demo script, reference slide, proposal block | How to show and quote it | Messaging house, offer decision | | | | | |
| 12 | Distribution and journey | Channels to prospects, product surfaces, the installed base; who is targeted and how leads are routed and handed to Sales; the journey from discovery to evaluation, purchase, first value, repeat use and expansion, with the trigger, the call to action, the proof and the friction at each step; the communications calendar by audience | Motion design, demand engine, value ladder | | | | | |
| 13 | Partner or prescriber sheet | What, for whom, how to talk about it, what never to promise; with a partner that co-delivers, a sheet for its teams agreed by both sides | Motion design, messaging house | | | | | |
| 14 | Internal launch note and wiki page | Whom we target and what we gain, not the feature list | Launch brief | | | | | |
| 15 | Activation sequences | Moments, triggers, messages, channels, owners | Value ladder | | | | | |
| 16 | Customer success | Success milestones, health signals, renewal and expansion triggers, when to escalate | Value ladder, evidence loop | | | | | |
| 17 | Support | Runbooks, billing and entitlement FAQ, upgrade, downgrade and refund flows, incident path | Offer decision, readiness | | | | | |
| 18 | Escalation path and contacts | Who answers what | Owners list in PROJECT.md | | | | | |
| 19 | Adoption threshold, KPI, measurement | Indicator, unit, denominator, window, baseline, source | Landing definition, evidence loop | | | | | |
| 20 | Measurement operations | The events and their names, the CRM fields, the billing references of the offer, how a sale or an adoption is attributed, the dashboards (links), who reconciles the forecast with actuals | Evidence loop, the Data owner | | | | | |
| 21 | Blind spots and hypotheses to validate | What the launch still does not know | Decision files | | | | | |
| 22 | Sources and systems of record | Every source used; where each changing figure lives (finance model, analytics, CRM, billing, roadmap, knowledge base, support tool) | All deliverables | | | | | |

The control block and the reading by team are framing: the skill fills them here. For sections 10 (the anti-scope part), 19 and 21 the framing already exists in the launch brief and the decision files: the skill puts their link in the Link column and copies nothing. For section 20 the "what it must hold" cell is the list of what must be defined. The others are content, owned by their owners, who write it or ask the skill for a draft to review; section 5 belongs to the revenue owner, and the skill never writes a price, a discount or a term into it. Tier 2: sections 1, 2, 4, 7, 8, 10, 14 and 19 at least, plus 5 and 17 when the offer or the bill changes. Tier 3: the one-page release record (the control block and section 1, with the release note and the in-app note linked). Sections with no owner, or due after the go / no-go, are flagged in the go / no-go.

## Reading by team

What changes for each team, what it must do by when, which sections to read, so nobody has to read everything.

| Team | What changes for them | What they must do, by when | Sections to read |
|---|---|---|---|
| Sales | | | |
| Customer success | | | |
| Support | | | |
| Marketing | | | |
| Partners | | | |
| Finance and billing | | | |
| Internal | | | |

## Sections with no owner

-

## Decisions log

Every change after the first approved version: an assumption, the offer, the copy, the scope. The earlier value stays readable.

| Date | Version | What changed | Evidence behind it | Approved by | Effective date | Teams notified, and who must act | Consequence |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

## Monthly review after D0

Held by the Feature Bible owner until the project closes. It reads the measures against the assumptions of the decisions, the objections heard, the product feedback that repeats and the questions the Feature Bible did not answer; what it decides is recorded in the growth review (`decision-review.md`), and any change to the message or the offer becomes a new version above.

| Date | What was read | What changes in the Feature Bible (version) | Sent to the review |
|---|---|---|---|
| | | | |

## Gaps

When the Feature Bible is assembled: each section missing a source, an owner or a due day, or to refresh, with who supplies it and by when.
