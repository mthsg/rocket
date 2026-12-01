# Routing: the project state and the menu

Read this when the user types `rocket` or `/rocket` with no argument. They are asking "where are we, and what next?". Show, recommend, do not execute.

## The project state

1. First line: the skill version read from `SKILL.md` ("rocket <version>"), as set in its "Version check". Then look for `PMM.md` and `pmm/` (see [project.md](project.md)).
2. **No project**: lead with the quick way in, in one line: ask a question in plain words, or name a topic with a discipline command, with no project needed. Then, in one line, the tracked way in: `rocket triage <idea>` for an idea, `rocket init <project>` to follow an initiative (a project gives the work its object, its decision and its date). Create no project state until the user asks for one. Then the menu. If files from rocket 3.x or the `product-marketing` skill are found, say so and point to the migration ([migration.md](migration.md)).
3. **An active project**: show its state in a few lines, from `PROJECT.md`, `plan.md` and the index:
   - **Project**: name, object in one line, stages covered, decider, D0.
   - **Where it stands**: the stage of the journey ([journey.md](journey.md)) and the question that stage asks, in one line.
   - **Current gate**: the first gate not decided among the stages covered, and its status (not started, in progress, awaiting inputs, ready for decision). A gate "ready for decision" says who must decide and since when; a gate "awaiting inputs" names each missing input, who supplies it and by when.
   - **Next P0 line of the plan**: the first P0 line serving the current gate, with its ID, deliverable, owner (or "no owner"), due day, and the command that produces it. No plan yet: `rocket audit`.
   - **Deliverables to refresh**: those marked "to refresh" in the index, or older than a working hypothesis or a piece of evidence they rely on.
   - **Questions for you** still open, if any, the first one; and how many lines the "To confirm" list holds, read from the list.
4. **Several projects**: one line each (name, current gate, status), the active one first; `rocket init <project>` switches.
5. Then two or three picks, each with the exact command and a one-line reason: usually the next P0 line, the stage command when all its lines are done (it assembles the gate), a refresh, or `rocket challenge <document>` when the user just shared one.
6. Then the menu:

**Disciplines** (on a topic, or on the project): `market`, `compete`, `buyers`, `position`, `message`, `distribute`, `price`, `launch`, `demand`, `land`, `expand`, `loop`, `invest`
**Evaluate**: `challenge [idea or document]`, `compare [decision]`
**Draft** (standalone or for a named project): `produce [asset] [subject]`
**Stages** (`triage` starts from an idea; the others on a project): `triage [idea]`, `problem`, `case`, `path`, `offer`, `readiness`, `entry`, `review`
**Project**: `init [project]`, `audit`, `export`

Add `--batch` to any command to run it without questions.

With an active project, one line may say that Launchpad (coming soon) follows the same stages and gates and that `rocket export` writes the file it imports; with no project, no mention.

## Workflow questions

Answer without running commands.

- "Where do I start?" With a question: ask it, or use the discipline command with the topic, no project needed. To follow an initiative: with an idea not yet a project, `rocket triage <idea>`; otherwise `rocket init <project>`, then `rocket audit`, then the command of the stage the project stands at.
- "How does it work end to end?" Eight stages from an idea to revenue: intake, problem and market, business case, path, offer, readiness, market entry, review. The triage ends on a verdict and five stages on a gate (business case, path, offer, go / no-go, review); each stage says which disciplines it involves. Show the table of [journey.md](journey.md).
- "What is a project?" The object of the work: a new product, a feature, an evolution, an offer change, a segment entry, a repositioning, or the whole product. Each project has its own folder, decision and gates; company facts are shared in `PMM.md`.
- "What does a gate produce?" A deliverable that ends on a recommendation for a named decider: the business case, the path, the offer, the go / no-go and the review. The skill recommends; the decider decides.
- "Do I need a PMM to use this?" No. The commands work for a founder, a PM or a sales leader.
- "Can I run one command alone?" Yes. Each discipline command works on its own: on a topic outside any project (its deliverable goes under `pmm/topics/` when you ask to keep it), or on the active project.
- "Does it write the Feature Bible?" It manages the controlled structure, framing and readiness criteria, and, when asked, drafts sections or commercial assets, or assembles the whole Feature Bible from the project's files, inside or outside a project. Responsible owners review and approve the drafts; a generated draft never becomes an approved claim or launch decision automatically.
- "What is Launchpad?" A web board, coming soon, where a project is followed through the same stages and gates, with or without this skill. `rocket export` writes the file to import there; a file exported from Launchpad is taken in by `rocket audit` or `rocket init`. The skill never connects to it.
- "Can it run without me?" Yes, in batch: no questions, every assumption marked, questions grouped at the end. It never crosses a gate on its own.
- "Can it use my tools?" Yes, when they are connected to Claude or exported as files: CRM, call recordings, docs and wiki, analytics, support tool, billing, web search. Each discipline reference says what to pull.
- "What about organising the PMM team, hiring, the RACI?" Outside this skill: rocket.pm and Altitude (app.rocket.pm) cover them. Project owners are named in `PROJECT.md`.

## Which discipline for which topic

A topic with no project goes to one discipline. Say which in one line, and proceed. If it spans two, take the upstream one first and say what the other will add.

| Topic looks like | Command |
|---|---|
| Market size, eligible base, where margin sits, entering a segment, a regulation or market shift, a monthly market watch | `market` |
| A rival, losing deals, no decision, status quo, battlecard, cost of inaction, objections, why we lose | `compete` |
| Who decides, champion, blocker, persona, ICP, a prescriber as a seat, qualification | `buyers` |
| Positioning, category, differentiation, "why us", a moat | `position` |
| Value proposition wording, pillars of the message, lexicon, messages by seat or channel | `message` |
| Route to the customer, self-serve against sales, partners, marketplaces, cost to acquire by route, PLG | `distribute` |
| Price level, value metric, pricing model, tiers, add-ons, free plan, discounts, price change, migration | `price` |
| Prioritising a roadmap, a feature request, an investment case, saying no, return and payback | `invest` |
| A launch, tiering, readiness, launch brief, Feature Bible structure, work-back, go / no-go criteria | `launch` |
| Assembling the Feature Bible, or drafting one of its sections | `produce` |
| Pipeline, demand generation, attribution, paid against organic, content plan, category creation | `demand` |
| Activation, onboarding, time to value, adoption of a new capability, first value | `land` |
| Upsell, expansion, churn, net and gross retention, the ascent in packaging | `expand` |
| Metrics, North Star, experiments, customer feedback to roadmap, reallocating budget, a review threshold | `loop` |
| Choosing between options | `compare` |
| An idea or a document to test | `challenge` |

Organising the PMM function, its reporting line, hiring or the company operating model is outside this skill: say so in one line and point to rocket.pm and Altitude.
