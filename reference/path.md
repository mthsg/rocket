# path: stage 3, the path and its gate

Apply [lifecycle controls](lifecycle.md) first, including the final authority and evidence check. For existing products the retrospective route takes precedence over new-launch defaults.

For each independently fundable object, identify the smallest credible intervention and the best alternative. Compare no new work and reuse first. Include build, buy, partner or a mix only where credible. Explain a material exclusion briefly. Compare incremental benefit, cost over H, time to first customer value, constrained capacity, control of data and relationship, dependency, reversibility and exit. Seek disconfirming evidence for the roadmap choice. Keep prices and packaging provisional for Design the offer. If a credible option changes assumptions, revise the open case or propose reopening the decided one. State the smallest next commitment and what would reverse it.

Apply [decision economics](economic-reading.md) to the next commitment. Keep a light case short. Separate recommended scope from authorization and cite evidence at the claim.

`rocket path` runs Choose the path (step 3, stage 3) and assembles sections 1 and 2 of `decision-offer.md`, from [gate-offer-decision.md](../templates/gate-offer-decision.md), the file it shares with the offer (a project that holds `gate-offer-decision.md` keeps it). For a small change to an existing product, one line is enough, and that line always considers reusing what exists and building nothing. When the path is not in question (a change to an existing product the team builds as usual), it raises no question of its own and never makes the path "awaiting inputs": the one line goes into section 1 of the decision file and is put to the decider with the offer. It is not a decision waiting on its own: it is decided with the offer (or with the offer recorded as not applicable), by the same person on the same day, two register lines; no open question holds it. The decision: nothing new, build, buy, partner or a mix, with what is committed to it. Run it with the protocol of [gates.md](gates.md). Of [objects.md](objects.md), read only the section of the project's object, and of its path when it is to buy or to partner.

## The stage

**The question.** What is the smallest and best way to deliver the outcome: nothing new, build, buy, partner, or a mix?

**Comes in with** a pursue decision. **Leaves with** the path chosen, what is underwritten for it, and the path gate (below).

<!-- @generated roles -->
- **Lead**: `invest` (the business reading of the path at rough grain (top line or bottom line, return, payback, cost of the route), who commits to it, the stop threshold).
- **Contribute**: `market` (the window, and what each month of delay costs), `compete` (is the capability why customers choose us; who else could buy or sign the same partner), `buyers` (whose customer it would be on each path), `position` (what must stay ours because it differentiates), `distribute` (A partner as a route; channel conflict), `price` (the margin each path leaves).
- **Not yet**: `message`, `launch`, `demand`, `land`, `expand`, `loop`.
- **Governance**: who decides the path, and who must agree; written in the decision roles of `PROJECT.md`.
<!-- @end roles -->

For most features the path is one line (build, and why nothing lighter would do). The comparison stays simple: a rough order of magnitude from the team is enough to see that buying costs far less than rebuilding, or the reverse. When buying or partnering is on the table, this stage is the heart of the project ([objects.md](objects.md)).

**Traps.** Assuming that an attractive opportunity must be built in-house; renting what differentiates; comparing options on different horizons; a partner chosen for speed that keeps the customer; funding with no stop written.

## Two gates in one file

The path, then the offer ([offer.md](offer.md)). The offer depends on the path.

- **The path is in question** when buying or partnering is the candidate path ([objects.md](objects.md)), or when the decider asks for the path to be decided on its own. The path gate is then decided on its own, with its own status on its row of the gates table and in the file's header, before the offer is worked.
- **The path is not in question** for most features, an offer change, a repositioning. Its gate still exists: section 2 holds one line, the path and why nothing lighter would do, marked "not in question"; it takes the status of the offer gate and is decided with it. No investment line is written for it; the four business questions of `invest` are answered on the "what it does to the business" row of the path table, without loading the whole of [invest.md](invest.md). The gate becomes "in question" again, on the same row, if a purchase or a partner appears on the way.
- **Batch.** A batch never crosses the path decision. If the recommended path is to buy (a leaning counts, when the gate is "awaiting inputs"), it stops after the path gate. Otherwise it goes on to the offer, marked "conditional on the path decision". An offer asked for on a path that is not the one recommended is written as options and criteria only, in the gate file, and the first line of section 1 says so. What a batch does after a gate "awaiting inputs" is in [project.md](project.md), batch rule 5.

## The gate: the path

Stage 3 of the journey. `invest` leads; the options are compared in the gate's own table, and in a `compare-sourcing.md` only when the decider asks for a finer study. The other disciplines answer one question each from what already exists, without a new deliverable ([journey.md](journey.md), stage 3). Keep it simple: this is a business reading at rough grain (does it move the top line or the bottom line, what return, what payback, what the route costs), not a model exact to the unit.

1. **The smallest intervention first.** What is the least that would unlock the value the business case found: making an existing capability discoverable, onboarding, a change of plan, price or terms, a service, communication? If one would do, it is the path.
2. **What rules an option out**, before comparing: a constraint that cannot be lifted (legal, data, licence), renting what differentiates us, handing the customer relationship to a third party with no way back. When the object is not one block, the path can differ by part (buy the commodity, build what differentiates).
3. **Compare the options left** on a few criteria written first, not weighted into a score: is the capability why customers choose us; time to market against the window; what it takes, as a rough order of magnitude from the team or whoever knows (building includes everything a mature product already has; buying or partnering includes integrating it and what leaving would cost); what it does to the business (top line or bottom line, rough return and payback, the cost to acquire a customer on the route it uses); who controls the customer, the data and the roadmap; the main risk; how reversible it is. Two rules settle ties: never rent what differentiates you; when the window closes before you could build, partner now with an exit written in.
4. **Rough is enough.** When one option is clearly cheaper and faster and nothing rules it out, that is the decision. A finer study is the decider's call, when the options look close. A figure only the team can give and that could change the answer makes the gate "awaiting inputs"; the skill never supplies it.
5. **Underwrite the recommended path** with `invest`: the return it must produce, who outside Product commits to it, the stop threshold written now. For a purchase or a partnership, the short variant of the investment line.
6. **For a buy or a partner**, list the terms the case depends on for whoever negotiates ([objects.md](objects.md)), and what must stay true afterwards.

The PM and the engineering lead own the scope and the build estimate; the PMM brings the market side; the decider named in `PROJECT.md` decides.
