# rocket

A Product Marketing skill for Claude. **What would have to be true for this to be worth building?**

- **Ask a question.** Should reporting be part of the standard plan? Get a working recommendation without creating a project.
- **Run an initiative.** Take a new opportunity through six decisions, from the first customer problem to the return on the investment.
- **Review a live product.** Which promises must you keep? Is another week of engineering worth more here than elsewhere?

**Building products is an investment activity.** Your team decides what to fund. Rocket helps compare the customer outcome, the value your business can capture and the work that would have to wait.

Built by Mathieu Seguy ([rocket.pm](https://rocket.pm)). An independent skill for Claude, unaffiliated with Anthropic.

This is version 4.0.0-beta.105. It includes method 2.5.4. [Install Rocket](#install).

## The journey: six steps, from an idea to revenue

A project is a new product, a feature, an offer change, a segment entry or a repositioning, whether you build it, buy it or deliver it with a partner. Whatever it is, it travels the same six steps. Each step asks one question and ends on a decision taken by a named person. The skill recommends; it never decides.

| Step | The question | Ends on | Command |
|---|---|---|---|
| 1. Explore | Is there a worthwhile opportunity? | Go on, merge with another idea, park or drop; a first qualification takes minutes, the deeper reading of the problem follows only if the idea deserves it | `explore` |
| 2. Make the case | Is it worth the investment? | Invest, reshape, defer or stop | `case` |
| 3. Choose the path | What's the best way to deliver it? | Nothing new, build, buy, partner or a mix | `path` |
| 4. Design the offer | How will we create and capture value? | The offer decided: positioning, price or plan, distribution; or not applicable, when nothing changes in what is sold | `offer` |
| 5. Prepare to launch | Are we ready to go to market? | Go or no-go | `prepare` |
| 6. Launch & learn | Did it work, and what should we do next? | Rollout checks (expand, hold or roll back), then the review: scale, iterate, pivot, maintain or sunset | `learn` |

The step Launch & learn is run with `rocket learn`; `rocket launch` stays the discipline that plans a launch.

## Match the effort to the decision

Every initiative starts in Explore. Ideas can be merged, parked with a trigger to revisit them, or dropped with a reason. An initiative that moves forward works through the six questions. If you join partway through, record earlier decisions with their sources and keep the open questions visible.

- **Light** for a local, inexpensive and reversible change. Aim for 5 to 15 minutes of desk work per step. Record the expected gain, known cost, alternative and stop condition. Name the smallest useful test, who reads it and when.
- **Intermediate** when the change affects a segment, several teams or a meaningful cost. Seek direct evidence on the condition that would change the decision. Compare an alternative and bound the rollout while uncertainty is material.
- **Strategic** when the commitment, price, contracts or cost of reversal are material. Check the downside, the status quo and the best other use of the resources. Name who controls each critical lever and who can commit the resources.

The durations are starting points for the working session. Collection and observation take the time they need. A quick AI-assisted benchmark can surface examples from sources you can verify. Keep the source alongside the observation and label the inference as a hypothesis. If a change leaves what you sell untouched, the offer decision can be recorded as not applicable with a reason, a name and a date.

A review can stay open while the service keeps running. Record what you can verify, the next event worth observing and who can check it. Maintaining a product still takes support. Withdrawing it can require a migration. Compare those costs before deciding where to spend more.

A step does not belong to one discipline. Each one says which of the twelve it involves: which lead, which contribute, and which must wait, and who must agree at its decision. `invest` leads the business case and the path, long before the launch; distribution matters as soon as you ask whether you can reach the people who have the problem. That matrix is the heart of the method ([reference/journey.md](reference/journey.md)).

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

Coming from an earlier version: the earlier step commands still work (`triage` and `problem` run Explore, `readiness` runs Prepare to launch, `entry` and `review` run Launch & learn; the skill says so once per project), and a project already started resumes at the right step. `land` now means the first value, and the launch is `launch` (the skill says so the first time); `activate` is split into `land` and `expand`; the pillar shortcuts (`understand`, `shape`, `launch`, `grow`) are gone.

## What supports a decision?

- **Evidence.** A campaign open tells you someone opened a message. Did the customer see the offer, use it and get the intended result? A missing record leaves that answer open.
- **Economics.** Rocket can calculate a break-even point from your inputs. Your team decides what return is worth pursuing.
- **Authority.** An agreement to investigate covers only that investigation. Record who approved what and when.
- **Access.** Your host and permissions determine which sources and exported files can be checked. Verify decisive citations against the original passages before committing resources.

## Review a live feature

In this fictional example, customers can already export invoices. A partner wants a deeper integration.

```text
rocket learn
The pilot report arrives Friday. Should we start scoping the integration now?
What would we lose by waiting? What would change your recommendation?
```

If a customer needs an existing export tomorrow, handle that commitment today. The integration can still wait for the report. If the intended buyers never had access to the first version, look for evidence about those buyers separately.

See [review guidance](reference/lifecycle.md) for existing products and [decision economics](reference/economic-reading.md) for the calculation. The [French worksheet](templates/initiative-fr.md) is optional.

## A typical project

Suppose your team sells scheduling software to maintenance firms.

```
rocket explore "Sales wants an invoicing module. What should we check first?"
```

Find the last job where billing broke down. Could a change to the existing export solve it? If the answer would change what you fund, agree on the smallest useful check and who can authorize it. Continue below only if the team approves a study.

```
rocket init
rocket audit
```
Identify the decision, the person who owns it and any earlier approvals. Use the audit when it can uncover a gap that changes the decision. For a light initiative, go straight from init to the current step.

```
rocket explore
rocket case
```
Explore goes on: who has the problem, how hard, what they do instead. Then the business case, sized against what would happen anyway, with a few lines the customer would read on the day the thing exists. It ends on a recommendation for the person deciding whether to invest, reshape, defer or stop.

```
rocket path
rocket offer
rocket prepare
```
Build it, buy it, or partner. Then the offer, the tier of the launch, the launch brief, the structure of the Feature Bible and the go / no-go criteria. The skill writes the framing and, when asked, complete drafts of sections and assets; your teams review and approve them.

```
rocket learn
```
Day 0, the rollout checks, then the review against the thresholds set before, and the business case reread against what happened.

Add `--batch` to any command to run it without questions: every assumption is marked, the questions are grouped at the end, and no decision is ever taken on your behalf.

## Get expert help: one topic, one discipline

Not everything is a project. To think one subject through, with no project, no step and no tracking unless you ask:

```
rocket price "should the reporting module be an add-on or sit in the top plan?"
rocket compete "why do we lose to the spreadsheet?"
rocket challenge "we should make the entry plan free to fight the free alternative"
```

For a first try, paste a rival’s announcement and your last sales note. Ask `rocket compete "Should we change what we tell buyers?"` You get a recommendation, the evidence behind it and what would change it. A rival announcing a feature and a buyer switching because of it are different signals.

For a launch review, give `rocket prepare` the intended audience and the latest test results. A team may be ready for a pilot while billing still blocks a paid rollout. The person responsible for the launch makes the call.

`produce` writes a complete draft of one asset (a battlecard, a one-pager, a FAQ, page or email copy, an onboarding message, a section of the Feature Bible), standalone or for a named project, every claim to check listed apart from the copy. A draft is never approved or published by the skill: its owners review and approve it.

## Launchpad

Launchpad, coming soon, is the web board that follows projects through the same six steps and their decisions. It works on its own; the skill is its helper. `rocket export` writes one file, `YYYY-MM-DD-<project id>.rocket` (exchange format 4), that you import there, and `rocket import <file>` brings a file exported from Launchpad back into the project. Run `rocket audit` when you also want the evidence and plan reviewed. A project can start on either side. You choose when to move its file. The file name never carries the project's title.

A `.rocket` is a zip with one entry per element of the project (a decision, a hypothesis, a plan line, a deliverable…). Each entry keeps the identifier it was given when it was created, and a version that changes at each edit. So when a file comes back, each side can tell, entry by entry, who moved on: a change made on one side is taken in, and a change made on both is shown and asked about, never settled by the date. Nothing is deleted because it is missing from a file. Without code execution, the skill writes the same content as separate files, which Launchpad imports together. Projects exchanged in the earlier format move to the new one at their next export.

## Where this comes from

The journey was checked, step by step, against methods used in the market: Amazon's Working Backwards (the announcement written before anything is built) and stage-gate approval processes where each function concerned agrees at several moments rather than once before release. [reference/sources.md](reference/sources.md) says what was taken from each, and what the journey has that they do not: the sizing of the case, the choice to build, buy or partner, a status on every piece of evidence, and a gate after the launch that reads the money.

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

Start a new conversation or session and type `rocket`. Check the version on the command response. With no project yet, ask a question or use `rocket explore` to qualify an idea.

## Languages

The skill is written in English. Claude answers in the language you write in, and deliverables follow the project's language. Command, step and discipline names, deliverable names and the values the commands read (statuses, decisions) stay in English.

## Licence

[Apache License, Version 2.0](LICENSE). You may use, modify and redistribute rocket, including inside a company and in a commercial product or service. When you redistribute it, keep the licence and the [NOTICE](NOTICE), say where it comes from (Mathieu Seguy, rocket.pm) and mark the files you changed. The licence gives no right to the name "rocket" or to rocket.pm (section 6).

Questions, feedback and ideas: [Discussions](https://github.com/mthsg/rocket/discussions).
