# readiness: stage 5, readiness and the go / no-go gate

Apply [lifecycle controls](lifecycle.md) first, including the final authority and evidence check. For existing products the retrospective route takes precedence over new-launch defaults.

`rocket prepare` (earlier `rocket readiness`) runs Prepare to launch (step 5, stage 5) and assembles `decision-go-no-go.md`, from [gate-go-no-go.md](../templates/gate-go-no-go.md) (a project that holds `gate-go-no-go.md` keeps it). Light for a small change (a release note, support told, who owns the rollback), complete for a new offer (billing, sales, support). The decision: go or no-go to market, with a review date if no-go. Run it with the protocol of [gates.md](gates.md). Of [objects.md](objects.md), read only the section of the project's object, and of its path when it is to buy or to partner.

## The stage

**The question.** Can we deliver what we promised to this audience now? For a paid release, verify billing. If a gap affects only a wider rollout, distinguish that blocker from the pilot decision. Never extend approval beyond its stated scope.

**Comes in with** an offer decided and a tier. **Leaves with** the framing documents, the Feature Bible structure, the thresholds, and the go / no-go gate (below).

<!-- @generated roles -->
- **Lead**: `launch` (launch brief, phasing and beta, landing definition, readiness by function, work-back, go / no-go criteria, Feature Bible structure).
- **Contribute**: `compete` (the frame of the sales cards), `buyers` (qualification: who to pitch, who not to), `position` (the promise the Feature Bible carries), `message` (the language the Feature Bible carries), `distribute` (routing and handovers), `price` (the price in the billing tool, the discount rules), `demand` (the runway brief), `land` (the activation path and its sequences, framed), `loop` (thresholds and instrumentation: no go without them), `invest` (the launch tranche, if not yet committed).
- **Not yet**: `market` (allowed: a refresh only if a catalyst moved), `expand`.
- **Governance**: each function concerned, blocking or consulted, and its answer recorded; written in the decision roles of `PROJECT.md`.
<!-- @end roles -->

**Traps.** A beta that measures affection; a yes in a meeting taken as readiness; a threshold with no instrumentation; several descriptions of the object in circulation; the date deciding instead of the readiness.

## The gate: go / no-go, framing documents and Feature Bible structure

For a light, limited launch, use the short route first: release communication, support informed, scope, rollback and the observation that serves the review. Add a blocking approval only when the team has already made it a requirement, or when the change presents a concrete risk that requires it. Record any such risk and who can resolve it. A generic question about existing access permissions calls for checking the implementation. It does not by itself require a new written discipline sign-off. Honour existing legal or regulatory requirements.

In a formal readiness gate, the skill produces the framing and records the Feature Bible's structure and status. On request it may also draft complete supporting sections or assets, without approving them or marking the gate ready. Lines it usually needs:

- `land` and `loop`, each for one question answered in section 4 of the launch plan, with no deliverable and without loading their reference: the activation event and its path, the thresholds and how they are instrumented (what the measurement agrees, short: [instrumentation.md](instrumentation.md)). Without them the landing definition is empty, and the go says so;
- `invest`, only when something is still to be committed (a launch spend, a build not finished): the return it must produce and the stop threshold;
- `launch`: the launch brief (from the offer gate, completed), the tier, phasing, the falsifiable landing definition, readiness by function, the work-back, the go / no-go criteria, and the **Feature Bible structure**: its sections, the owner of each, its due day relative to D0, what each section is built from, its status;
- `demand`, when the tier needs a runway: the runway brief, not the campaigns.
- `compete`, part 2 of the battlecard file: readiness records which sales cards are needed, against which alternatives, with what verified proof and owner. The skill can draft complete cards on request; Sales enablement approves the answers before release. A draft created earlier stays a draft, not field-ready solely because the launch reaches readiness. Refresh stale competitive evidence first.

The plan lists each asset (FAQ, pitch, objection answers, demo, activation sequence, page or email) with owner and due day. Responsible owners can write it themselves or ask the skill to produce a complete, sourced **draft**; `challenge` reviews it. Readiness depends on actual approved and usable assets, not on whether the skill drafted them.

Assembled long before D0, the gate reads each criterion as it stands and names what each still needs; its status follows step 9 of the protocol; it is "awaiting inputs" too while criteria are not met because the work is still to be done before the decision date. The object profile can replace the criteria and the roles (the announcement of a purchase, a launch with a partner: [objects.md](objects.md)).

The gate deliverable is the go / no-go page: the criteria written before, readiness line by line with its evidence (a test invoice, a seller's recorded pitch, a published article; a yes in a meeting is not evidence), the adoption threshold and its instrumentation (no instrumentation, no threshold; no threshold, no Tier 1), the Feature Bible structure's status, and the recommendation: go, or no-go with its reason and a review date. A no-go blocks the announcement and the enablement, not the technical release. Record the decision-maker as reported. Record who communicates the decision only when the user gives that information. Marketing sets the announcement date inside the window the go opens. Each function concerned answers as a blocking approver or as consulted, as agreed before the gate, and the user records the answer with who gave it and when; a refusal says what would lift it; and readiness asks whether the organisation can carry the object and whether what is delivered is what was decided, without reopening the offer: that was the earlier gates' question. A refusal on a legal or regulatory ground is not open to arbitration. An amber that the go accepted (a dashboard promised for after day 0) is carried to the first reading, which checks it.
