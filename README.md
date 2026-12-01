# rocket

A Product Marketing skill for Claude, driven by commands. It runs the rocket.pm method on your own work, two ways: **a project, stage by stage**, from the moment an idea comes in to the review that reads the money it made; or **a single topic**, with one of the twelve disciplines, when you only need to think one subject through.

Built by Mathieu Seguy ([rocket.pm](https://rocket.pm)). An independent skill for Claude, not an Anthropic product. Product Marketing is the function that turns a product into a business: it connects what you build to the market you sell into, the promise you make to the value the customer understands, and both to the revenue you collect.

**Building products is an investment activity.** Every stage of the journey is a decision to put more money, time and people behind an idea, or not, and every recommendation answers the same question: **what would have to be true for this to be worth building?**

This is version 4.0.0-beta.96. It is written for the person who does the work: a product marketer, a product manager or a founder.

## The journey: five phases, eight stages, from an idea to revenue

A project is a new product, a feature, an offer change, a segment entry or a repositioning, whether you build it, buy it or deliver it with a partner. Whatever it is, it travels the same stages. Each stage asks one question, and ends on a decision taken by a named person. The skill recommends; it never decides.

| Phase | # | Stage | The question | Ends on | Command |
|---|---|---|---|---|---|
| I. Find the opportunity | 0 | Intake | Does this idea deserve a study? | A verdict: study, merge, park, drop | `triage` |
| | 1 | Problem and market | Is there a problem worth sizing? | A checkpoint | `problem` |
| II. Decide where to invest | 2 | Business case | Is it worth pursuing, against doing nothing and the best other use of the same means? | Gate: pursue, reshape, park, stop | `case` |
| | 3 | Path | Nothing new, build, buy, partner, or a mix? | Gate: the path | `path` |
| III. Design the business | 4 | Offer | What do we sell, to whom, against what, at what price, through which route? | Gate: the offer | `offer` |
| IV. Entry to growth | 5 | Readiness | Can we bill, and is the field ready? | Gate: go or no-go | `readiness` |
| | 6 | Market entry | Does the market see, understand and reach the offer? | A first reading: expand, hold, roll back | `entry` |
| V. Learn and reinvest | 7 | Review | What revenue or retention did it produce, and what do we change? | Gate: scale, iterate, pivot, maintain, sunset | `review` |

At the review, the two questions are kept apart: is the offer worth keeping as it is, and does the next increment deserve new means? An iterate names the stage it reopens; maintain keeps the offer and stops developing it; sunset withdraws it, designed like a launch. When a threshold cannot be read yet, the review stays open with its measure, its threshold and the date it will be read again: "we do not know yet" is not a decision.

A stage does not belong to one discipline. Each one says which of the twelve it involves: which lead, which contribute, and which must wait, and who must agree at its gate. `invest` leads the business case and the path, long before the launch; distribution matters as soon as you ask whether you can reach the people who have the problem. That matrix is the heart of the method ([reference/journey.md](reference/journey.md)).

## The twelve disciplines

What a product marketer knows how to do, in four pillars. Each has a command you can run on its own. The number is a display order, not the order of the work.

| Pillar | Discipline | Command |
|---|---|---|
| **Understand** | 01 Map the Terrain | `market` |
| | 02 Get Ready for a Fight | `compete` |
| | 03 Know Who's Paying | `buyers` |
| **Shape** | 04 Own Your Unfair Advantage | `position`, `message` |
| | 05 Design Your Distribution | `distribute` |
| | 06 Design Your Revenue | `price` |
| **Roll-out** | 07 Orchestrate the Launch | `launch` |
| | 08 Build Your Demand Engine | `demand` |
| | 09 Land the First Value | `land` |
| **Grow** | 10 Expand What Works | `expand` |
| | 11 Close the Feedback Loop | `loop` |
| | 12 Invest in What Moves the Business | `invest` (`fund` still works) |

Other commands: `init` (scope a project), `audit` (score the evidence for the next decision and write the plan), `challenge` (test a reasoning or a document), `compare` (options on explicit criteria), `produce` (a complete draft of one asset, standalone or for a named project, never approved or published by the skill), `export` (see Launchpad below).

Coming from an earlier version: `land` now means the first value, and the launch is `launch` (the skill says so the first time); `activate` is split into `land` and `expand`; the pillar shortcuts (`understand`, `shape`, `launch`, `grow`) are gone.

## What it holds you to

- **Think of everything.** Each discipline carries the list of every input a senior PMM would check: competitive intelligence well beyond a rival's homepage, market catalysts, every seat at the buying table, pricing inputs, readiness in every function.
- **Evidence or nothing.** Every claim is a fact with its source, a hypothesis, or an opinion with its author. No invented figure, no invented quote. An empty box is next week's work.
- **No cost made up.** The skill never estimates a cost, an effort or a threshold. Those come from your team; when one is missing, it says which, and who can give it.
- **The business, at rough grain.** Does it move the top line or the bottom line? What return, what payback, what does it cost to acquire a customer on the route it will use? A range is enough to decide; a model exact to the unit is not the point.
- **The numbers come from you; the skill does the arithmetic.** It structures the drivers, the counterfactual, the scenarios, the return, the payback and the break-even from your team's figures. It never supplies a value, not even an "illustrative" one.
- **Build, buy or partner, asked early.** At intake, then settled at the path. When buying clearly costs less than rebuilding something that does not differentiate you, that is the answer.
- **The status quo is the competitor you forget.** It is on the field with the rivals, every time.
- **One decision, one named owner.** And before each gate, who must agree: you ask them, and you record the answer.
- **Your data, when connected.** If a CRM, call recordings, analytics, a support tool or billing is available in Claude, each command says what to pull and uses it before asking you.

## A typical project

The example below is invented. Tidewell sells scheduling software to small maintenance companies.

```
rocket triage "Sales wants an invoicing module, half our lost deals mention it"
```
Claude restates the idea as a problem, checks what traces exist, gives a first guess at build, buy or partner, and recommends: study. It asks whoever brought the idea to confirm the problem as restated.

```
rocket init
rocket audit
```
The project is scoped: its object, the stages it will cover, the decision expected and who takes it. The audit scores the evidence for that decision and writes the plan.

```
rocket problem
rocket case
```
Who has the problem, how hard, what they do instead. Then the business case, sized against what would happen anyway, with a few lines the customer would read on the day the thing exists. It ends on a recommendation for the decider: pursue, reshape, park or stop.

```
rocket path
rocket offer
rocket readiness
```
Build it, buy it, or partner. Then the offer, the tier of the launch, the launch brief, the structure of the Feature Bible and the go / no-go criteria. The skill writes the framing and, when asked, complete drafts of sections and assets; your teams review and approve them.

```
rocket entry
rocket review
```
Day 0, the first reading, then the review against the thresholds set before, and the business case reread against what happened.

Add `--batch` to any command to run it without questions: every assumption is marked, the questions are grouped at the end, and no gate is ever crossed on your behalf.

## One topic, one discipline

Not everything is a project. To think one subject through:

```
rocket price "should the reporting module be an add-on or sit in the top plan?"
rocket compete "why do we lose to the spreadsheet?"
rocket challenge "we should make the entry plan free to fight the free alternative"
```

The discipline works on the topic alone, and keeps its deliverable apart from your projects. A plain question gets its answer in the reply; work of substance gets the discipline's deliverable.

`produce` writes a complete draft of one asset (a battlecard, a one-pager, a FAQ, page or email copy, an onboarding message, a section of the Feature Bible), standalone or for a named project, every claim to check listed apart from the copy. A draft is never approved or published by the skill: its owners review and approve it.

## Launchpad

Launchpad, coming soon, is the web board that follows projects through the same stages and gates. It works on its own; the skill is its helper. `rocket export` writes one file, `YYYY-MM-DD-<project id>.rocket` (exchange format 4), that you import there, and a `.rocket` exported from Launchpad is taken back in by `rocket audit`. A project can start on either side. The skill itself never connects to anything: you move the file. The file name never carries the project's title.

A `.rocket` is a zip with one entry per element of the project (a decision, a hypothesis, a plan line, a deliverable…). Each entry keeps the identifier it was given when it was created, and a version that changes at each edit. So when a file comes back, each side can tell, entry by entry, who moved on: a change made on one side is taken in, and a change made on both is shown and asked about, never settled by the date. Nothing is deleted because it is missing from a file. Without code execution, the skill writes the same content as separate files, which Launchpad imports together. Projects exchanged in the earlier format move to the new one at their next export.

## Where this comes from

The journey was checked, stage by stage, against methods used in the market: Amazon's Working Backwards (the announcement written before anything is built), Discovery Discipline and its F.O.C.U.S.E.D. method (a promise stated early, in a short form), and stage-gate approval processes where each function concerned agrees at several moments rather than once before release. [reference/sources.md](reference/sources.md) says what was taken from each, and what the journey has that they do not: the sizing of the case, the choice to build, buy or partner, a status on every piece of evidence, and a gate after the launch that reads the money.

## Install

### Claude Code

```
git clone https://github.com/mthsg/rocket.git ~/.claude/skills/rocket
```

To update later: `git -C ~/.claude/skills/rocket pull`, then start a new session (a running session keeps the skill it loaded).

To keep a copy of an older version, move it outside `~/.claude/skills/`. Any folder left there, even renamed, is loaded as a second skill and competes with the new one.

### Claude.ai and the Claude app

1. Download `rocket.zip` from the [latest release](https://github.com/mthsg/rocket/releases/latest) (under **Assets**).
2. In Claude, open **Settings > Capabilities > Skills**, choose **Upload skill** and select the zip.
3. Make sure the skill is switched on.

In Claude.ai there is no project folder: each file comes back as a document. Keep `PMM.md` and `PROJECT.md` in a Project, or paste them back, so the next command can read them.

### Check it works

Start a new conversation or session and type `rocket`. The first line of every answer states the version. With no project yet, the menu leads with `rocket init`.

## Languages

The skill is written in English. Claude answers in the language you write in, and deliverables follow the project's language. Command, stage and discipline names, deliverable names and the values the commands read (statuses, decisions) stay in English.

## Licence

[Apache License, Version 2.0](LICENSE). You may use, modify and redistribute rocket, including inside a company and in a commercial product or service. When you redistribute it, keep the licence and the [NOTICE](NOTICE), say where it comes from (Mathieu Seguy, rocket.pm) and mark the files you changed. The licence gives no right to the name "rocket" or to rocket.pm (section 6).

Questions, feedback and ideas: [Discussions](https://github.com/mthsg/rocket/discussions). Contributions are welcome: see [CONTRIBUTING.md](CONTRIBUTING.md).
