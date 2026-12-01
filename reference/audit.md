# audit: the evidence for this project's decision

Score, for the active project, the state of the evidence the expected decision needs. The disciplines scored are those the matrix of [journey.md](journey.md) marks as leading a stage the project covers, up to the next gate not yet decided; a discipline that only contributes to a stage is not scored and gets no plan line: its one question is answered in the stage's own file. The later stages are listed on one line each, to be scored when they start, so the first plan stays short. A stage whose gate is already decided (a project that arrives with a decision taken, from Launchpad or elsewhere) is not scored again: its disciplines are read for the next decision, a gap gets a plan line only when it blocks the next gate, and the audit never reopens the decided gate nor asks again for the deliverables it would have used. Open with what we know to date, find the weakest link, and write the plan. Do not fix anything here: the plan says which commands will.

The audit does not measure an organisation. It asks, discipline by discipline: is there enough evidence, for this object, to take this decision? Whole-product work is a project like any other, audited the same way.

## Step 1: context

A `.rocket` file (or a format 3 `rocket-project.json`) in the project folder, or handed over by the user, that the "Exchange" line of `PROJECT.md` has not read yet: the project moved in Launchpad. Take it in first ([exchange.md](exchange.md), "Coming back from Launchpad"), say what changed, then audit.

Read `PMM.md` and `PROJECT.md` (object, profile, stages covered, decision, timing, decider). No project: run the scoping questions of [init.md](init.md) in one message, or infer them in batch, and create the project first.

When a connector or a file is available, pull what the scored disciplines' "Data to pull" lists, before asking; with none, do not load those references for it. Then one evidence round per stage at most: for each discipline, the most recent proof for this project (a document, a number, a verbatim, a decision, who carries it). "I don't know" is an answer: it scores 0 unless other evidence shows otherwise. Batch or no answer: score from what you have, mark every inferred score, and say so in the report's first line.

## Step 2: what we know to date

Before any score, one section:

- **Facts about the object**: each with its value, source and status. What it does, for whom, when, at what scope; with sub-objects (`PROJECT.md`), per sub-object.
- **Contradictions** between documents: the same data point with several values (scope, horizon, beta population, denominator of an objective). Each one is amplified by the field; harmonising them is a blocking decision, not a copy edit.
- **Proof of the need, separated from proof of value.** A corpus can prove the need with real verbatims and contain nothing on perceived value or willingness to pay. Say so.
- **Market markers**: usable (sourced) or not (to source or remove before any external use).
- **Deliverables already there** (from the index), with their date and whether they are to refresh.

## Step 3: score the disciplines that lead the stages covered

The evidence scale, the only one:

| Score | Meaning |
|---|---|
| 0 | Nothing, or nobody has thought about it |
| 1 | An opinion, an unsourced claim |
| 2 | Hypotheses partly supported, contradictions still open |
| 3 | Enough to decide, from one source |
| 4 | Ready for the decision: two sources of different kinds, a named owner |

Evidence against the project's hypothesis is evidence: score how solid it is like any other, and write "contradicted" in the reading. A 3 that contradicts the hypothesis is a strong finding, not a weak score. For `launch` the score reads the readiness that is proven: solid evidence that nothing is ready is a low score, with its evidence.

Score the evidence for this decision, not the quality of a document or the seniority of whoever holds an opinion. When torn between two scores, take the lower one and say what would lift it.

For each discipline scored, record: its objective for this project; its ideal timing relative to D0; its real state (done, partial, not done); the deliverables expected; the key questions; what was done; the score with its evidence; for a score under 3, the consequence of the gap for the decision.

| # | Discipline | Question for the project | What to check | Evidence that scores 4 | Weakness signal | Command |
|---|---|---|---|---|---|---|
| 01 | Map the Terrain | Is there a market for this object, and why now? | Eligible base by segment (who could use it and pay), intensity of the need, a dated catalyst, share reachable through our routes, where margin sits | An eligible base counted from a source, and a dated catalyst confirmed by a second kind of source | The market is described by its total size, not by who is eligible | `market` |
| 02 | Get Ready for a Fight | What will the customer choose instead, including doing nothing? | The field ranked by deal frequency and cost (named rivals, indirect alternatives, workarounds, doing nothing); teardown of the rivals that matter; what lost or hesitant buyers say | A ranked field from deal data and a dated teardown, cross-checked with buyers' words | "It is a market basic" with no teardown; losses summed up as price | `compete` |
| 03 | Know Who's Paying | Who signs, who uses, who blocks for this object, and do they fit our customers? | Seats, trigger, fears, outside prescribers, fit with the current base and ICP, refused segments | Real, dated verbatims from two kinds of source, per seat that matters | A persona portrait that changes no decision | `buyers` |
| 04 | Own Your Unfair Advantage | Does the target understand why this, over the real alternative? | One description of the object in circulation; promise against the real alternative; difference hard to copy; place in the product's existing positioning | A validated positioning used unchanged by Product, Sales and Marketing | Several descriptions of the object in circulation | `position`, `message` |
| 05 | Design Your Distribution | Through which route does it reach the customer, at what cost? | Route by segment, role of each relay, the surface that carries discovery and the users who cross it, cost to reach | A route per segment with its cost or surface size, from data | The route is assumed from habit | `distribute` |
| 06 | Design Your Revenue | What value do we capture, and where does it sit in the offer? | Value metric, place in the offer (base, tier, add-on, hybrid), willingness to pay, options costed in ranges | Willingness-to-pay evidence and costed options read on the same criteria | An offer choice made by removing short-term risks | `price` |
| 07 | Orchestrate the Launch | Is the release prepared as a behaviour change to obtain? | Tier, launch brief, readiness by function with evidence (billing tested), falsifiable landing definition, Feature Bible structure with owners | A signed launch brief, readiness evidenced line by line, a threshold instrumented | A launch reduced to a release note | `launch` |
| 08 | Build Your Demand Engine | Will the right audiences meet the value before and after D0? | Created against captured demand for this object, runway, content tied to a buying moment | A runway plan tied to a segment and an observed behaviour | Volume of content is what gets measured | `demand` |
| 09 | Land the First Value | Is the first act of value defined and measured, and the path to it built? | Activation event, denominator, window, baseline; the path and its biggest drop | An activation metric with its baseline, from analytics, read against interviews | The first act of value is vague | `land` |
| 10 | Expand What Works | Is the ascent designed in the offer, and are retention and expansion read by segment? | Expansion triggers, net and gross retention by segment, churn by cause | Retention and expansion read by segment and cohort, with their thresholds | Expansion sold by calls; net retention read alone | `expand` |
| 11 | Close the Feedback Loop | Will field evidence come back and decide something? | Thresholds set before D0, review dates, decision owner, sources that will feed the review | Thresholds written before, with a review date and an owner | Verbatims piled up, never arbitrated | `loop` |
| 12 | Invest in What Moves the Business | Is the investment underwritten by a return, a co-investor and a stop rule? | Underwriting sentence, co-investor outside Product, tranche, stop threshold set now | An investment line with a named co-investor and a written stop threshold | Funded because it was asked for | `invest` |

**Ideal timing**, relative to the beta (B) and release day (D0), to fit to the object and the tier (an object with no beta counts from the dates its profile names, [objects.md](objects.md)): 01 at B minus 4 to 6 months; 02 at B minus 4 months, refreshed at D0 minus 1 month; 03 at B minus 3 months; 04 at B minus 2 months, frozen at D0 minus 6 weeks; 05 at B minus 2 months; 06 at B minus 6 weeks (the beta serves as a price test); 07 from D0 minus 8 weeks; 08 from D0 minus 6 weeks; 09 before the beta; 10 before D0, its thresholds with the review's; 11 at B minus 2 weeks; 12 before the build, the purchase or the agreement is committed (the path decision). All the work of stages 1 to 4 precedes the beta, otherwise the beta produces no usable evidence. A Tier 2 or 3 compresses these delays.

**Earlier gaps, outside the stages covered.** Do not score them. When a stage the project does not cover holds something the decision needs (a project that starts at readiness with no positioning, one that starts at the offer with no named alternative), list it in one line under "Earlier gaps, not scored" and give it a P0 line in the plan if it blocks the gate.

## Step 4: weakest link, and the catch-up form

The **weakest link** is the lowest score that caps the decision, upstream first: a hole upstream caps everything downstream. One paragraph: why it caps the decision, with the evidence. When what caps the gate is an input only the team can give (a cost, an effort, a legal answer) rather than a discipline, say so: the weakest link is that input, with its I-n line and who supplies it.

When D0 is within about eight weeks (or past) and the earlier stages left nothing written, or their disciplines score 1 or less, the report takes the **catch-up form**, written here in full (no other file is loaded for it). It keeps three parts only: part A as the real state of each discipline, with no score for those the audit does not score; part B, the diagnosis; part C, the blocking decisions. The actions, flows, measure and calendar go to the plan, not to the report.

## Step 5: the plan

Write `pmm/<project>/plan.md` from [templates/plan.md](../templates/plan.md), or update it if it exists (keep the IDs and statuses already there). With one stage to its gate, use the template's compact view (seven columns); with several, the full view. Every rule below applies to both; in the compact view, the implied columns take their default.

- One line per deliverable needed for the decision: every score under 3, every blocking earlier gap, every existing deliverable to refresh, and one gate line per gate the project covers.
- **Type**: framing (a decision or an analysis the skill can produce) or asset (a support deliverable the skill can draft on request, which the responsible team reviews and approves). Listing an asset in the plan never requires drafting it automatically; a requested draft does not imply sign-off.
- **Serves gate**: the gate the line is needed for, usually its stage's; a line that must be ready earlier serves the earlier gate (an adoption threshold serves the go / no-go gate, since no go without it).
- **Priority**: P0 is needed before the gate it serves; P1 from D0 to D+30; P2 from D+30 to D+90; P3 until the next decision. Before D0 every line is P0 for its gate, so the gates order the work; with no release date, lines are P0 or P3.
- **Due**: a day relative to D0 (or to the next gate date), from the ideal timing above. When that timing is already past (a project that arrives late), write "before the gate" and name who gives the date.
- **PMM role**: owner and autonomous, owner with support, supplies the material, recommends, not involved.
- **Owner**: one named person. Lines with no owner are flagged at the top of the plan: they are the ones that make projects fail. When the missing owner is the same for many lines (no PMM named on the project, for the framing lines the skill produces), flag it once at project level rather than on each line.
- The tier decides which asset lines enter the plan (see the tiering table in launch-bible.md).
- Order the P0 lines in causal order, except when a downstream deliverable holds the evidence an upstream decision needs; then it goes first, and the line says why.

## Step 6: report and record

Save the full report as `pmm/<project>/audit-YYYY-MM-DD.md` from [templates/audit-report.md](../templates/audit-report.md). Never overwrite an earlier audit: a new audit is a new dated file that opens with what moved since the previous one.

In the reply, one screen: the score table, the weakest link, the P0 lines with their owners (or "no owner"), the files written, and the next command (usually the stage the project stands at: `rocket problem` or `rocket case`, or the stage holding the first P0 line). Update `PROJECT.md`: gate statuses, checkpoint line, questions for you, the "To confirm" list (inferred scores and facts added, confirmed ones removed), deliverables index (the audit and the plan).


## Avoid

- Scoring the organisation, the presence of a person, or the beauty of a document.
- Scoring disciplines that lead no stage the project covers.
- Generic plan lines ("improve positioning"): each line names a deliverable, an owner and a due day.
- Calling a line P0 for a gate it does not serve: P0 means needed before that gate, and the next P0 line is the first one of the current gate.
- Writing asset content in the plan: the plan lists assets, their owner and what the framing gives them.
