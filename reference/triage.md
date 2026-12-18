# triage: an idea before it becomes a project

The opening of Explore (step 1, stage 0 of [journey.md](journey.md)). `rocket explore [idea]` (earlier `rocket triage`) takes an idea from anywhere (a leader, Sales, Support, Product, a customer) and decides in one sitting whether it deserves a project. Every idea comes in through the same door. What it must show depends on what the next action costs and how easily it can be reversed. It writes one line and one short card in `pmm/ideas.md` from [templates/ideas.md](../templates/ideas.md). It does not open a project: a "study" verdict hands over to `rocket init`.

## The stage

**The question.** Does this idea deserve a study? Every idea comes in through the same door, whoever brought it. Rules: [triage.md](triage.md).

**Comes in with** an idea, usually worded as a solution. **Leaves with** a problem, an initial evidence check on seven lines, a verdict, and for a study: what it must learn first, the envelope and the decision date.

<!-- @generated roles -->
- **Contribute**: `market` (is anything moving that makes it matter now), `compete` (what two or three alternatives already offer), `buyers` (who has the problem, and are they ours), `loop` (the traces already in hand: tickets, requests, reviews, usage, lost deals), `invest` (the envelope and the date of the study; a first guess at the path: build, buy or partner).
- **Not yet**: `position`, `message`, `distribute`, `price`, `launch`, `demand`, `land`, `expand`.
- **Governance**: who owns the roadmap and decides whether the idea is studied; written in the decision roles of `PROJECT.md`.
<!-- @end roles -->

**The requester confirms.** Whoever brought the idea reads the problem as restated and confirms it is theirs, in writing. A need captured once and then interpreted is how the thing delivered ends up differing from the thing asked for.

**Traps.** The rank of whoever brought the idea standing in for evidence; a solution studied when a change to what exists would do (onboarding, price, communication, configuration); a study with no end date.

## Step 1: the idea as a problem

Ideas usually arrive as a solution. Rewrite the idea as the problem it solves: who has it, in which situation, how often, and what they do today instead. Keep the original wording on the card, with who brought it and the date, and have that person confirm the problem as restated: the card records the confirmation, or that it is still missing. With several ideas at once, run the steps for each and end with them side by side. An idea to buy a company or sign a partner is restated the same way, as the customer problem or the capability it would bring, with "buy" or "partner" kept as the candidate path; the discretion defaults of [objects.md](objects.md) apply from the card on: for a purchase, the card says who may know and uses a code name (in the original wording too, in square brackets), and the envelope of the study is asked of whoever brought the idea.

The card asks what the person who brought it can answer in a few minutes:

- the idea in one sentence, and the problem it solves (who, when, how often);
- the evidence they have (customers, deals, tickets, quotes, data);
- what customers do today instead;
- what happens if nothing is done for a year;
- the benefit expected: new customers, expansion, retention, price, cost to serve, strategic;
- the urgency and why (a deal at risk, a rival's move, a regulation, a date);
- their own confidence (a hunch, some signals, strong evidence).

Interactive: ask for what is missing in one message. Batch: fill what the request and the files give, each entry with its status, and leave the rest empty.

## Step 2: a quick evidence check

A five-minute AI-assisted benchmark can surface examples from material available in the session. Record what you actually checked and link each source. Mark inferences as hypotheses and claims you could not verify as unverified. Use these signals to pick the next question or a reversible test. On a parked idea keep the trigger for resuming it, and on a merged idea link the initiative that takes it over.

Before any opinion, look for traces of the problem where they already exist, using the connectors and files available ([sources.md](sources.md)): lost or stalled deals that mention it (CRM), support tickets and feature requests, app store reviews, call recordings, usage data, and what two or three alternatives that matter already offer. Say what was pulled, from where, with which filter. Nothing found is a finding too.

**A first guess at the path: build, buy or partner.** Ask it of every idea (or write "not applicable" when nothing new is to be delivered, as for a repositioning or an offer change), in one line each, with what is known today: does a product on the market already do this well (a candidate to buy or to partner with), would building it mean redoing years of someone else's work, is the capability what customers would choose us for? It is a guess, labelled opinion; it tells the study what to look at and is settled at the path decision ([path.md](path.md)).

Then ask whether something that already exists would solve it: a capability customers do not find, onboarding, a change of plan or price, communication, configuration, a service. If so, the verdict is usually to merge into that work, not to study a new object.

## Step 3: the reading

Read the idea on seven lines, each with a short reason and its status:

| Line | What it asks |
|---|---|
| Frequency | How many customers have the problem, how often |
| Intensity | Does it block a purchase, cause churn, or just annoy |
| Strategic fit | Does it serve the strategy and the tension recorded in `PMM.md` (no `PMM.md`: read it from the documents given, as a hypothesis, or "unknown") |
| Reach | Is it our base and ICP, or an audience we cannot reach today |
| Evidence | How solid the traces of the problem are: one opinion, or data and customer words from more than one source (how strongly people feel it is intensity) |
| Rough feasibility | Known and short, or unknown and long (from the team, never estimated by Claude) |
| Constraints and dependencies | Regulation, a licence, a partner the object would depend on, platform rules |

Each line is strong, medium, weak or unknown (say what would settle it; feasibility is unknown until the team gives it). No total and no pass mark: a single weak line on intensity, reach or evidence can be enough to park or drop, and the verdict says which line decided it. A team that wants a score sets its own grid and records it in `PMM.md`.

## Step 4: the verdict

One of four, labelled opinion, with the line that decides it:

Which result could change the decision in time? Check who already has it, when it arrives and what would be lost by waiting. Compare a short clarification, waiting and a dedicated study. If only one commitment expires, address that obligation separately. Fund discovery when the [value of earlier information](economic-reading.md) justifies the cost and displaced work. Otherwise recommend the best available action or park with a specific trigger.

- **study**: worth a project; propose `rocket init <project>` with the object and its kind (feature, offer change, segment entry, repositioning) and the candidate path when it is to buy or to partner, the probable sub-objects and the stages to cover (usually from stage 1). Name what the study must learn first: the one or two unknowns that would end it early, and the cheapest evidence for each. Ask whoever owns the roadmap for the study's envelope (people, time, any spend) and the date its decision is due, and record the answer in their words; with no answer the two cells stay empty and the question goes on the card. A study with no end date is a parked idea that costs money;
- **merge**: it belongs to a project that already exists; name it and add the idea to its working hypotheses or questions;
- **park**: a sound idea at the wrong time; name the trigger that reopens it (a date, an event, a signal) and who watches it;
- **drop**: written reason, addressed to whoever brought the idea, so they know why and what would change the answer.

The skill recommends; whoever owns the roadmap decides, or the decider the object profile names. Record study only when explicitly authorized by the decider. Asking whether to study grants no resources. In batch, later commands proceed on the verdict as a hypothesis, and open questions stay on the card until a project exists. Record the verdict and, later, the decision on the idea's line.

## Step 5: record and close

Add or update the idea's line and card in `pmm/ideas.md`; parked ideas keep their trigger visible at the top. Without a filesystem, return the card as a document. Close with one next step: `rocket init <project>` for a study, the project's command for a merge, or nothing for park and drop.
