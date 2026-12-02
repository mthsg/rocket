# init: scope a project

`rocket init [project]` scopes a project and places it on the journey ([journey.md](journey.md)): what it is about, in which context, which stages it will travel, which decision it must produce, when, decided by whom, owned by whom. It writes `pmm/<project>/PROJECT.md`, and `PMM.md` if the company file does not exist. It does not produce positioning, a plan or a business case: it records what is true today and what is still open, so the audit and the stages start from it. File rules: [project.md](project.md).

## Step 1: create or reopen

- **`rocket init <project>` on an existing project**: reopen it, make it active in `PMM.md`, show its scope and gates in five lines, and ask what changed. Do not reopen confirmed lines without a reason.
- **New project**: create `pmm/<project>/` and its `PROJECT.md`. No name given: propose a slug from the object.
- **No `PMM.md`**: create it from [templates/pmm.md](../templates/pmm.md) with what this project reveals about the company, or keep company facts in the project's "Company context" if the user prefers a single file.
- **`PMM.md` of an older schema (2, 1 or no marker) or files from the `product-marketing` skill**: read [migration.md](migration.md). `init` may always add the "Projects" section and this project's line to the older `PMM.md`, in any mode, without touching its other sections or its marker. Everything else is migration: interactive, propose it before writing; batch, put it in "Questions for you" and move nothing ([project.md](project.md), "PMM.md written by several commands").
- **A `.rocket` file (or a format 3 `rocket-project.json`) and no project folder**: the project was born in Launchpad. Follow [exchange.md](exchange.md), "A project born in Launchpad": it replaces Steps 2 to 4 below, and may write a plan and a gate file.
- **Called from another command**: finish the scope, then resume that command.

Never silently overwrite an existing file.

## Step 2: read before asking

Scan what the user can give so they do not repeat known facts: specs, briefs, release notes, website and pricing pages, sales deck, win/loss notes or CRM exports, board or planning documents, earlier deliverables. In a code or docs repository: README, marketing pages, pricing configuration, changelog. Check which connectors are available and record them in `PMM.md` "Data sources available"; pull a first sample where it answers a question below.

What you read is a hypothesis "inferred from <document>" until confirmed. Two documents describing the object differently are already a finding: note the contradiction.

## Step 3: the six scoping questions

One round, two when an answer reveals a material gap. Assert the likely reading and invite correction rather than asking open questions. Batch, or nobody answers: write the inferred reading with its status and list the open points in "Questions for you".

1. **The object**, in one sentence, and its kind: new product, feature, evolution of an existing product, offer change, segment entry, repositioning, or the whole product. Then the **candidate path** when it is not simply to build: to buy, or to partner. An idea worded as a purchase or a partnership is typed by the problem or capability it brings, and the purchase or partnership is its candidate path. The kind and the path select the profiles every later command reads ([objects.md](objects.md)); say in one line what they change (the stages that weigh most, who decides, what day 0 is; the path profile wins on those three). When the candidate path is not public, set discretion before anything is written, from the defaults of [objects.md](objects.md); the project slug names the object, not the other party. A restricted purchase or partnership gets two code names at once, written on the confidentiality line: one for the party, one for the project, used for the folder, the slug and the title; a descriptive slug ("mid-market-germany") is not a code name and is not kept for a restricted project. Batch: apply the defaults and list what was not done because of them. Then: **is this one decision or several?** An object often bundles parts that could each be pursued or stopped on their own (two modules, a feature and a partner channel, an offer change for two segments). Test: could the decider say yes to one part and no to another? If so, list the sub-objects, each in one line with what it is and for whom, and record them in the scope. Each sub-object is assessed and decided on its own at the gate; one project and one folder still hold them all. Batch: propose the split as a hypothesis, or record "one decision" with its reason.
2. **The context profile** (each part can be mixed: one line per part, for example own app plus a partner-held account): who owns the product (own product, third-party product hosted or distributed, white label), how it makes money (subscription, usage, commission or revenue share, one-off, in-app purchases, advertising, included with no direct revenue), for whom (B2B, B2C, B2B2C, two-sided), through which route (self-serve, assisted sales, partners or prescribers, app stores, marketplace). Propose the reading; it decides which passes of [profiles.md](profiles.md) every later command runs (app stores, consumers, partner-held product, regulated product, usage or commission revenue). Add "regulated activity" when the object touches money, credit, insurance, health, personal data, minors' data or a licence.
3. **The steps.** Say at which step the project stands today (and, in the file, the stage inside it, 0 to 7), from what exists and what is already decided, then which steps today’s work covers. A new initiative starts with Explore and carries all six questions if pursued. A project can start the requested work later, for example with an already built release at Prepare to launch. For each earlier question, carry a decision with its source or an open question with who can answer it. A limited assignment is a work scope inside the journey. Write how and when the remaining decision work resumes.
4. **The decision expected**: the next dated one the user needs, usually the gate of the last stage covered: pursue, reshape, park or stop (business case); the path (nothing new, build, buy, partner or a mix); which offer, for whom, at what price or in which plan, through which route; go or no-go to market; scale, iterate, pivot, maintain or sunset (review).
5. **Timing and roles**: release or beta date if one exists (it places every piece of work in time; for an offer change, a repositioning, a purchase or a partnership, day 0 is what the object profile says), the date the decision is needed, who decides each gate (a purchase is decided by whoever leads it, usually outside Product Marketing; a partnership names who negotiates for us), and the decision roles that already have a name (PM, revenue owner, Marketing, Data).
6. **What exists already**: documents, connected sources, earlier deliverables (they are indexed, not redone).

When the project covers stage 5, propose a **tier** (1, 2, 3) with its reason, as provisional (otherwise leave it for later): it will be frozen at the offer gate (or in the launch brief if the project skips stage 4). Criteria, without loading anything else: Tier 1 when at least two hold (new value or a new module; an impact on offer, price or entitlements; distribution through a network or a partner; an argument against a free alternative) and a case clears; Tier 3 for a one-off addition or a fix with no new message; Tier 2 otherwise, and whenever no case clears yet, saying what would lift it.

Do not ask for messaging, taglines or preferences on the deliverables: that is later work. For an evolution of an existing offer, describe the candidate object only as far as the business case needs it ([case.md](case.md), "The boundary with the offer").

## Step 4: write

- **Identifiers**: every entry written is cited by the end of its identifier (`decision:k7qa`), drawn as [project.md](project.md) says.
- `PROJECT.md` from [templates/project.md](../templates/project.md): scope, timing, the decision roles the stages covered need (drop the others), owners named so far, the gates of the stages covered ("not started"; the others are left out; a decision already taken at an earlier stage goes on the line "Decided before this project", and is not redone), working hypotheses already visible, questions for you, deliverables index with what already exists. Set its language from the request.
- `PMM.md`: only durable company facts, each with its status, and the project's line in "Projects", marked active. An older-schema `PMM.md` gets only the "Projects" section and this line (Step 1).
- Sub-objects, when the object holds several decisions: one line each in the scope of `PROJECT.md`.
- The "To confirm" list of `PROJECT.md`: every inferred entry written, with where it sits.
- Copy the schema markers verbatim.

A list of steps to cover sets the project’s scope. It does not request their execution. An explicit `rocket init`, including `--batch`, stops after creating or refreshing the project context unless the user expressly asks to run another command or take the initiative through its steps now. Use the existing project file for the light route. Create each decision file only when its step is requested, and keep only the fields needed to record that decision.

Completion check: the files exist (or were returned as documents) and every line carries a status. In the scope notes, name the visible steps, for example “Design the offer” when the offer profile applies. Keep internal numbers only where the resume line needs them. Notes in the chat are not a substitute.

## Step 5: wrap up

Summarise in a few lines: the object, its kind and its candidate path, the stage it stands at, the stages it will travel, the decision, the decider, the date, the provisional tier, what is open. Then one next step:

- For a light initiative, go straight to the current step using its short route and the evidence already in the project. For a larger initiative, use `rocket audit` when it will reveal a gap that changes the decision.
- One narrow, urgent question on the table: the discipline command that answers it.
- Batch, with more asked than the scope ("do it all"): continue at the appropriate depth without waiting, under the batch rules of [project.md](project.md).
