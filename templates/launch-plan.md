# Launch plan: [feature or offer]
<!-- rocket:template launch-plan -->

Starting tool of 07 Orchestrate the Launch (`rocket launch`): the Launch Plan. The framing documents of a launch: brief, tier, phasing, landing definition, readiness, work-back, go / no-go criteria. On a project, the offer decision starts sections 1 and 2; the go / no-go decision reads the rest. Release = engineering, launch = announcement, land = adoption: only the landing pays. Full mechanics: `reference/launch-bible.md`.

## 1. Launch brief (one page, started at the offer decision, signed by PM and PMM)

| Field | Content |
|---|---|
| Feature, version | |
| Target segment | |
| Channels concerned | |
| Tier (1, 2, 3) and P&L justification | |
| PMM owner (one person) | |
| Owner of the landing (if different) | |
| One-sentence promise | |
| Public anti-scope (what this version does not do) | |
| Value hypothesis and available evidence (graded) | |
| PM's quantified adoption hypothesis and measurement method | |
| Surface that will carry discovery (empty state, onboarding, trigger) and users crossing it per month | |
| Offer, price, entitlements impact (yes / no; decision expected from the revenue team, date) | |
| Prerequisites: legal, support, data (instrumentation), partners, marketing (date) | |
| Risks and blind spots | |

Signatures: PM ____ PMM ____ Date ____

### The seven decisions, written before the release

Target ____ ; value sentence ____ ; channel ____ ; price ____ ; single KPI ____ ; success threshold ____ ; test duration ____.

## 2. Tier

| Tier | Criteria (at least two) | Preparation | What it earns |
|---|---|---|---|
| 1 | New value or module; offer, price or entitlement impact; network or partner distribution; argument against free | ____ (set with the team) | Full orchestration, leadership support, press, full Feature Bible |
| 2 | Visible improvement; one targeted segment or channel; no price impact | ____ | Enablement and targeted campaign, light Feature Bible |
| 3 | One-off addition or fix; no new message | ____ | Changelog and in-app note |

Default: Tier 2. No P&L case, no Tier 1. Tier proposed at init: ___ · Tier frozen (offer decision or this brief): ___ on ___

## 3. Phasing

| Phase | Population | Entry criterion | Exit criterion (go / no-go) | Date |
|---|---|---|---|---|
| Internal or closed alpha | | | | |
| Closed beta (ICP accounts, edge cases, sceptics) | | | | |
| Open beta or early access | | | | |
| General availability | | | | |
| Partner or network opening | | | | |

### Beta plan (written before recruiting)

- Objectives (three at most, each a question the launch needs answered):
- Participant criteria (ICP match, edge cases, enthusiasts and sceptics) and list:
- Give and get (what they receive, what they give), in writing:
- Feedback rhythm and channels:
- Measures (activation, recurring use, satisfaction, stated price acceptance, blocking bugs):
- Exit criteria and thresholds, set by ____ on ____:
- Outputs expected (message, price note, FAQ, proof and references, fixes):

## 4. Landing definition (written before the announcement)

"It has landed when ___ % of [segment] does [adoption behaviour] within [time], which moves [retention or revenue metric]."

- Mechanics that produce this number (onboarding, in-product nudge, first-value moment):
- Pair of indicators: the customer outcome (moment of value, who is eligible, cadence of the job) and the money it should move (baseline, owner in finance):
- Why the first should produce the second, other explanations, delays:
- Denominators in the order of the journey (eligible, exposed, started, first value, value again, paid or expanded), cohort start and window:
- Instrumentation (event dictionary and its owner, data checks, dashboard, Data certification; `reference/instrumentation.md`):
- Adoption loop (how one user brings the next):
- Threshold set by: ____

## 5. Readiness: inside first

Green: ready, with its evidence. Amber: not ready, with a named owner and a fix date. Red: blocks the announcement, and says what would lift it. Not asked: nobody has put the question to the function yet; it counts as red. An amber with no date counts as red until its owner gives one. Each function is a blocking approver or consulted, agreed before; record its answer yourself, with who gave it and when.

| Function | Question | Role and answer (blocking or consulted; who answered, when) | Status | Owner | Gap and fix date |
|---|---|---|---|---|---|
| Product and engineering | Rollout plan, and a rollback plan with its trigger? | | | | |
| Sales | Can they pitch today, with a talk track and objection handling? Quote tool, CRM fields and incentives updated? | | | | |
| Support | Do they have the documentation before the tickets? | | | | |
| Customer Success | Is there a rollout plan for the accounts that matter, and who among existing customers is told what, when? | | | | |
| Partners | Do they know, and can they carry the message? | | | | |
| A partner that co-delivers (one line per function on its side) | Is its own readiness evidenced, and is the handover between the two companies tested end to end? | | | | |
| Billing | Does the plan exist in the billing tool, does the meter count the right unit, can a seller quote it, does the line appear on a real invoice? | | | | |
| Legal | Materials, terms, personal data, security, accessibility, mentions validated? | | | | |
| Administrative | Can the customer order, pay, be billed and cancel on their own? | | | | |
| Data | Events instrumented and verified firing, dashboard ready? | | | | |
| Product Marketing | Feature Bible delivered, announcement ready, sequenced after internal enablement, date clear of other company announcements? | | | | |

Blurry seams between these functions ("was that Marketing or Product?"):

If the date cannot move (trade show, regulator, commitment): ship on the date and announce as Tier 3; orchestration comes when the inside is armed.

## 6. Assets by tier: owner and due day

The skill frames these assets; their owners write them from this plan and the Feature Bible structure. Each one is also a line of `plan.md`.

| Asset | Needed for this tier | Owner | Due (relative to D0) | Built from |
|---|---|---|---|---|

Usual assets, by audience (keep those the tier needs):

- **Internal**: Feature Bible (full or light); internal launch note (what it is, whom we target and what we gain, how it works, who has access, where, where to ask questions, what not to say); internal FAQ; all-hands moment.
- **Sales**: enablement one-pager (where to find it, price, what it changes, short pitch, audience x what they gain x sentence to say, demo in a few clicks, what not to promise, availability); 30-second and 2-minute pitches; demo script; objection bank; qualification questions; value calculator; pricing guide.
- **Support and CS**: help articles, macros, known issues, escalation path; adoption play and expansion talk track.
- **Existing customers**: announcement email, in-app content (announcement, tour, tooltips, empty states, activation checklist), release notes, onboarding and activation sequences.
- **Prospects**: page, pricing page if the offer changes (price validated by the revenue team, promise by the PMM), announcement article, demo video, comparison page, campaign assets.
- **Partners and prescribers**: one-page sheet, co-branded material, integration guide.
- **Press and analysts**: release, briefing material, fact sheet, customer quotes.

## 7. Work-back

| Week | Evidence and insight | Offer and message | Readiness and assets | Adoption and review |
|---|---|---|---|---|
| T-8 | | | | |
| T-6 | | | | |
| T-4 | | | | |
| T-2 | | | | |
| D0 | | | | |
| D+30 | | | | |
| D+60 | | | | |
| D+90 | | | | |

## 8. Go / no-go criteria, written before, and day 0

The criteria the go / no-go will be read against: billing tested, field ready, legal and data validated, threshold instrumented, Feature Bible sections due before D0 validated. On a project, the decision itself is recorded in `decision-go-no-go.md`. The PM signs the solution (ready to ship); the PMM signs going to market (ready for market); Marketing sets the announcement date inside the window.

Criteria: ____

Rule: any red delays the announcement; an amber passes only with a named owner and a date.

Day-0 runbook (written and rehearsed at D-1):

| Time | Action | Owner | Channel | Done |
|---|---|---|---|---|
| H-1 | Final checks, flag ready | | | |
| H0 | Release, pages live | | | |
| | Internal announcement, before any customer hears | | | |
| | Customers, then press, social, community | | | |
| | First metrics check and issue triage | | | |
| End of day | Recap to the company | | | |

War room channel and the people in it who can decide: ____ · Rollback trigger and who pulls it: ____

## 9. Review dates

| Review | Date | Owner | Threshold it reads |
|---|---|---|---|
| Rollout check after D0 | | | Access, billing, incidents, first use; each amber the go accepted |
| D+30 | | | |
| D+60 | | | |
| D+90 | | | |

The review itself is the review decision (`decision-review.md`).

## Blind spots and open questions

What this deliverable could not see (coverage gaps, sources not reached, seats not met) and the questions still open, each with the command or evidence that would close it.

-

## Changes

When this file is refreshed rather than rewritten, add one line per update.

| Date | What changed | Evidence behind it |
|---|---|---|
| | | |
