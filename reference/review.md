# review: stage 7, the review and its gate

Apply [lifecycle controls](lifecycle.md) first, including the final authority and evidence check. For existing products the retrospective route takes precedence over new-launch defaults.

Apply [decision economics](economic-reading.md) to the next commitment. Keep a light case short. Separate recommended scope from authorization and cite evidence at the claim.

`rocket learn` (earlier `rocket review`), once the rollout is read, runs the review of Launch & learn (step 6, stage 7) and assembles `decision-review.md`, from [gate-growth-review.md](../templates/gate-growth-review.md) (a project that holds `gate-growth-review.md` keeps it). The decision: scale, iterate, pivot, maintain or sunset, or the review stays open. For a lessons-only request on a closed or external project, `learn` holds a post-mortem instead (below): no decision, lessons and adjustments to the path. Run it with the protocol of [gates.md](gates.md). Of [objects.md](objects.md), read only the section of the project's object, and of its path when it is to buy or to partner.

## The stage

**The question.** What revenue or retention movement did this produce, and what do we change?

**Comes in with** thresholds set before D0 and, when there is one, a business case with its driving assumptions. **Leaves with** the review gate: scale, iterate, pivot, maintain or sunset (below), or an open review with its measure, threshold and reread date, and the business case reread against what happened.

<!-- @generated roles -->
- **Lead**: `expand` (retention, recurring use and expansion, read against their thresholds), `loop` (the reading against thresholds, the decision rule, the reallocation), `invest` (expected against actual return, the next tranche or the stop).
- **Contribute**: every other discipline contributes, as the place an iterate or a pivot sends the work back to: `market` (did the base or the catalyst move), `compete` (win/loss since launch), `buyers` (who really bought and used), `position` (message gaps), `message` (message gaps), `distribute` (routes read by their cost and yield), `price` (price realised, discounts given), `launch` (readiness misses), `demand` (created against captured demand), `land` (who reached first value, and where the path breaks).
- **Governance**: the review calendar and who decides each review; written in the decision roles of `PROJECT.md`.
<!-- @end roles -->

**The review loops.** An iterate names the stage it reopens: the offer (stage 4) when value is used and not captured, readiness (stage 5) when the field cannot carry it, market entry (stage 6) when the target does not see or reach it. A pivot reopens the problem (stage 1) when the customer or the problem changes, the path (stage 3) when build, buy or partner changes, the offer (stage 4) when the proposition or the commercial model changes. Lessons feed intake: what the review learnt about the market enters `pmm/ideas.md` or `PMM.md`.

**Traps.** Reporting instead of deciding; crediting the object with what would have happened anyway; an assumption quietly replaced by its actual; nothing ever stopped; the money already spent given as a reason to spend more; requests taken as proof that the next increment pays; an occasional use read on a window shorter than its cycle; stopping the development confused with withdrawing the offer.

## The gate: the review

`expand`, `loop` and `invest` lead it. For a feature or an offer change they answer in the gate file itself (sections 2, 3 and 6), with no deliverable of their own and without loading their reference; a Value Ladder or an Evidence Loop is written only when the review covers a whole product or a segment.

The levels follow the object's revenue model ([business-models.md](business-models.md)) when it is not a subscription. The review opens on section 5 of the go / no-go file: what each first reading found, and each amber the go accepted, lifted or not. It then reads adoption against the threshold set before D0, by level: adoption (first use), activation, recurring use, deepening, satisfaction, conversion to an adjacent offer, attributed revenue, support tickets on known gaps. Then message gaps, field feedback, the questions the Feature Bible did not answer, and the diagnosis of any miss: a product, message or readiness problem, with evidence. Undeduplicated ticket volumes are upper bounds; a thinly filled CRM allows no statistical reading; check that each threshold is measurable with the n available.

For the decisive claim, distinguish what was shipped or communicated, what customers did and the business result. Compare with the baseline or reference group when available and name any concurrent change that could explain the result. State the limits of attribution. If the threshold is unreadable, record the measure, threshold, next reading date and reader.

**The business, at rough grain.** Before recommending, say which line the object moved (top line or bottom line), the return against what it took, the payback (with no retention figure from the team, both readings of [invest.md](invest.md), never the favourable one alone), and what the route cost, as far as the figures given allow; a cost the team never gave leaves the answer open, and the review says so.

**A decision taken before 4.0.0-beta.52 is never rewritten.** A review decided continue, accelerate, fix or stop stays as it was recorded; it is read, never proposed again. For display only: accelerate reads as scale, fix as iterate, stop as sunset when the offer was withdrawn and maintain when it was not; continue has no equivalent and is shown as it is.

**Two questions, never merged.** The review answers them apart, in section 6 of the gate file:

1. **Is the offer, as it stands, worth keeping?** Does it deliver enough value for the job and the segment it promised, read at the cadence that job has, and is what it brings worth what keeping it costs (support, security, commitments, dependencies)? Enough value is not the absence of requests: it is the job done to the standard the customer needs.
2. **Does the next increment deserve new means?** What it adds compared with keeping the offer as it is, against the best other use of the same capacity. Revenue the offer already makes does not fund the next increment, money already spent does not justify it, and a backlog of requests only proves that requests exist. The figures come from the team; the review structures and computes them, it never supplies them.

**The case reread.** With no business case (a project that arrived late), reread the working hypotheses of `PROJECT.md` and the threshold the decider stated, whatever its form. The review takes the three to five assumptions that drove the business case, and the return the investment line was underwritten for, and reads each against what happened: confirmed, revised or refuted. A revised assumption keeps its original value visible next to the new one, and the review says whether knowledge improved or performance changed. The movement credited to the object is the movement beyond what would have happened anyway: where a comparison group exists (accounts not exposed, a staggered rollout, the period before), use it; where none does, say the reading is a correlation.

## Name the gap before prescribing work

A miss is diagnosed before anything is added. Each hypothesis says what would refute it, so the next reading can settle it.

| Gap | What shows it | What would refute it | What follows |
|---|---|---|---|
| Product: value | Users finish the path and the outcome is still not enough | The outcome stays the same once the job is completed | Iterate (product), the critical job only |
| Product: experience | Drop-offs before value, errors, confusion, support load | Users reach the value and still do not care | Iterate (product): first value, reliability |
| Offer | Value delivered, little paid conversion or margin | Real offers refused, or economics poor after the change | Iterate (offer), stage 4 |
| Route | The right users never exposed or helped | The right audience, reached, still declines | Iterate (route or message), stage 6 or 4 |
| Readiness | The field cannot carry it: sellers, support, billing | The field is ready and the reading does not move | Iterate (readiness), stage 5 |
| The opportunity does not hold | Weak intensity, no real consequence of the problem, better substitutes | New evidence shows a segment for which it is worth it | Sunset or maintain, or a pivot that reopens stage 1 |
| The evidence is not mature | Window shorter than the use cycle, cohort too small (a broken measure is an iterate on readiness, below) | A test declared beforehand stays inconclusive | The review stays open: measure, threshold, reread date |

A change of the customer, the problem, the proposition, the commercial model or the delivery is a pivot, and names the belief that changed; more features under the same premise are an iterate, not a change of course.

## Where to look when a level misses

Starting points, not conclusions. When those who use the object are not those who must pay for it, read each line for the right population. An iterate reopens stage 4, 5 or 6, a pivot stage 1, 3 or 4: the last column names those.

| What is observed | Where to look first | Stage it sends back to |
|---|---|---|
| Reach without interest | The segment, or the fit between problem and message | 1, or 4 (`position`, `message`) |
| Interest without activation | Friction to first value, or a value perceived as weak | 5 (`land`), or the product |
| Activation without purchase | Price, packaging, willingness to pay, friction to buy | 4 (`price`) |
| Purchase without retention | A promise beyond the product, an incomplete use case | 4 (`position`), or the product |
| Use without revenue | Value delivered and not captured: entitlements, value metric | 4 (`price`) |
| Revenue without margin | Cost to serve, support load, cost of the route | 4 (`distribute`, `price`) |
| Retention without expansion | No adjacent job served, or the next offer not discovered | 4 (`price`, `expand`: the ascent in the offer), or the product |
| Good customer measures, poor return | Acquisition cost, size of the investment, timing | 4 (`distribute`, the cost of the route), or a pivot of the path (3, `invest`) |

## Which step gave way: the process diagnosis

The tables above read the object. Read the path too, whenever a review recommends an iterate, a pivot or a sunset, and in every post-mortem: a miss often starts in a step that was skipped, done too lightly for the size of the bet, or decided without an owner. One line per step: done at the right depth, too light, skipped, or gave way, each with its evidence.

| Step | Gave way when | What shows it |
|---|---|---|
| Explore | The solution came before the problem; the alternative, doing nothing included, was never named | No statement of the problem older than the solution; a field read written after launch, or never |
| Make the case | No counterfactual, no stop condition, or a case written to justify a decision already taken | The case dated after the commitment; no stop threshold; one scenario for a strategic bet |
| Choose the path | Build taken by reflex; reuse, buy or partner never compared | A path decision with a single option |
| Design the offer | Price, plan or route set late, by default, or by one function alone | The price set after the release date; several descriptions of the object in circulation |
| Prepare to launch | The go given on the release date, not on readiness | No threshold set before D0; readiness lines with no evidence; billing never tested |
| Launch & learn | No rollout rule, no review held, or a review that reported instead of deciding | No expand, hold or roll back reading; no dated review; "decide later" |
| Any step | A decision nobody owned, or owned by a committee | A decision with no named decider |

A light step is not a fault in itself: a small, reversible bet travels light by design ([journey.md](journey.md), "By size"). It is a finding when the cost of the miss shows the bet deserved more depth than it got. Separate what the team could know at the time from what only hindsight shows, and name steps and decisions, never people's failings: a decider is named as the role that held the decision.

## A closed project, or one run outside Rocket: the post-mortem

`rocket learn` on a project already stopped, withdrawn or abandoned, or one never run with Rocket, holds a post-mortem. There is no gate to decide: the outcome was decided, or the project simply ended. The post-mortem looks for what to change next time.

- **The record first.** No project folder: create it with [init.md](init.md), its scope marked closed, the steps it travelled and who decided each one. Rebuild what was decided, when, by whom and on what evidence, from the documents and figures the team gives, each line with its source and status. What cannot be rebuilt is a gap, never a guess.
- **The case reread**, as above, against the business case or the working hypotheses, whatever their form.
- **Two diagnoses**: the object, with the gap tables above; the path, with the process diagnosis.
- **Written** as `post-mortem.md` in the project folder, with no gate file and no decision record: what happened, what each diagnosis found with its evidence, what the team could have known at the time, and the adjustments below. A post-mortem never reopens a decision; a new idea it raises starts at Explore.

## Adjust the path to the organisation

A review or a post-mortem that finds a step that gave way ends on an adjustment to how this organisation runs the path, not on a report. Each adjustment names the step, the change (a default depth for this kind of object, a step not to skip, a decision role to name, a check to add, a threshold to set before D0), who owns the change, and the next project that will apply it. The skill proposes; the person the team names for the process accepts or refuses. An accepted adjustment is written in `PMM.md`, "Constraints and decisions already taken", with its date and source, so that `init` and every step read it on the next project. A process that no miss ever changes is not being used.

## The recommendation

The recommendation is **scale, iterate, pivot, maintain or sunset**, with what each would need, read through the two questions:

- **Scale**: the evidence holds; keep the offer and put more means where value and economics repeat. It needs the capacity and the guardrails named.
- **Iterate**: same customer, same problem, same proposition: fund one named correction to one named gap, with its kind (product, message, offer, route or readiness), the stage it reopens (4, 5 or 6, as the decider names it), its budget from the team, its threshold and its date.
- **Pivot**: a meaningful change of the target customer, the problem, the proposition, the commercial model or the delivery; it names the belief that changed and reopens stage 1, 3 or 4.

An iterate or a pivot is recorded only with the stage the decider names. Until it is named, the decision keeps the decider's words with its outcome unset, and the stage is a question to the decider; the skill never picks it.
- **Maintain**: keep the offer and stop developing it. An active decision, not neglect: its customers are served and its obligations owned (support, security, contracts). Stopping the development is not switching it off.
- **Sunset**: withdraw the offer; the Feature Bible gets its new version the day it is decided ([launch-bible.md](launch-bible.md)). It is compared with maintaining it on the same lines (cost of running it, value customers lose, revenue and contracts at risk, migration, legal and data obligations, trust), each from the team or a source, and designed like a launch: the customers to migrate, the commitments to honour, the promise to withdraw, who tells whom. It is proposed only: nothing is switched off without the decider.

The review sets the next review dates with the team (D+30, D+60 and D+90 are the usual marks, then a monthly adoption review with a decision log and a quarterly portfolio review) and the owner of each.

**The review stays open when a threshold cannot be read yet.** In a retrospective without original targets, follow lifecycle section 6. Record missing targets and proposed future checks separately. The following scheduling rule applies to planned reviews. "We do not know yet" is not an outcome, and "decide later" is still forbidden: an open review names the measure, the threshold and the reread date, and the approved plan carries on as it is. The gate keeps its status "in progress", nothing is recorded as a decision, and the review closes later with one of the five outcomes.

- **A review held before the horizon of a threshold** reads that level "not conclusive yet" and stays open on it, with the date it will be readable. An outcome can still be decided on another level already readable (an iterate on a message or readiness gap shown with its evidence); the level that cannot be read keeps its measure, threshold and reread date in section 7 of the gate file and as the next review's plan line, without counting as a decision.
- **The rank of a review** (`G-REVIEW`, `G-REVIEW-2`…) is given when the review opens, in the order reviews are held; a review only planned has a date and no rank yet.
- **A threshold stated as a gross volume** is read both ways, gross and beyond what would have happened anyway, until the decider says which one counts.
- **No threshold set before D0**, level by level: say so first. The review sets the threshold with the decider, takes the first reading as its baseline, and stays open on that level with its reread date; a broken measure is an iterate (readiness), so that the next reading can be made.
- **Before D0** (the project covers the review but nothing is released yet; when it covers readiness too, `land` and `loop` have already run for its gate, and this only assembles): the gate prepares the thresholds, the instrumentation and the review calendar, and its status stays "in progress" with the D+30 date; the review itself happens then. Thresholds and instrumentation serve the go / no-go gate: no go without them.
