# compare: options on explicit criteria, then a recommendation

`rocket compare [decision]` puts two or more options side by side on criteria written before anyone looks at the options, and ends with one recommendation for the named decider. It serves any choice in a project: which segment to pursue, which offer, which route, which date, which tier, keep or retire. The offer gate uses it for the offer options; the offer decision note of `price` is its packaging form. `challenge` tests one reasoning; `compare` chooses between several.

## Run it when

A decision has more than one credible answer, a gate needs its options compared on the same criteria, leadership asks "what are our options?", or a recommendation was made by eliminating risks rather than by comparing value.

## Steps

1. **The decision.** Restate it in one sentence: what is decided, by whom (from `PROJECT.md`), by when, and what happens if nobody decides. Read the project files: strategic tension, working hypotheses, gate statuses.
2. **The options.** At least two. Include those the user named, the one nobody named that the context calls for, and doing nothing or keeping things as they are when it is a real option. Each option described in one line, precise enough that two people would cost it the same way. Options that are variants of one another are merged.
3. **The criteria, before the scores.** Write them before filling a cell, from the decision and the stage's question.
   - **Must-haves**: conditions an option has to meet to stay in (a blocking constraint, a partner commitment, a legal rule). An option that fails one is out; say why.
   - **Trade-off criteria**: what the options are compared on. Usually short-term revenue, medium-term revenue, risk with existing customers, the channel or partners, speed to market, cost and effort (from the team, never estimated by Claude: a cell without a sourced cost stays empty and says who can give it), reversibility, fit with the strategic tension, and the evidence available. Four to seven criteria; add the one the context calls for.
   - Say for each criterion what good looks like. Do not weight the criteria into a single score: a weighted total hides the trade-off the decider must see.
4. **Fill the grid.** One cell per option and criterion, with its status. Money in ranges with their assumptions; an empty cell is a gap, not a zero. A sensitive cell needs two sources of different kinds.
5. **Read the trade-off.** In a few sentences: where the options really differ, which criterion decides, and what each option costs on the others. Check the recommendation against the strategic tension.
6. **Recommend.** One option, labelled opinion, with the evidence behind it, what it gives up, and what would change the recommendation (thresholds and dates). No recommendation by postponement: "decide later" is an option only with the metric, threshold, date and reader that will settle it. A choice made by eliminating short-term risks rather than by value anchors a bad decision for a long time.
7. **Prerequisites and review.** What must be true before the option recommended can start, and when the choice will be reviewed, against which indicator.

## After a gate on the same decision

A compare run after a gate deliverable exists on the same decision (the offer gate's offer options, the business case gate's recommendation, a sub-object already recommended) says so in its first lines. If the gate is not yet decided, the comparison is an input to its next refresh ([gates.md](gates.md), "Refreshing a decision not yet taken"). If the gate is decided, it reopens it ([gates.md](gates.md), "Reopening a decision"):

- interactive: the gate file gets a dated revision with what the comparison found and the revised recommendation; the gate status becomes "reopened";
- batch: the gap between the gate and the comparison is noted in the gate file as "pending review by the decider", and the gate's recommendation, status and decision record are never changed by the batch.

## The path of a project

At the path gate ([path.md](path.md)), the options are nothing new, build, buy and partner, on the gate's few criteria; what rules an option out is read first; the file is `compare-sourcing.md`.

## Deliverable

Fill [templates/compare.md](../templates/compare.md) and save it as `pmm/<project>/compare-<topic>.md`, with its index line. Batch: no question; options and criteria inferred are marked "inferred from <source>", and the decider is named "to confirm" if `PROJECT.md` does not name one.

## Avoid

- A grid filled before the criteria are written: it builds the criteria around the favourite.
- A single weighted score.
- A "do nothing" option left out when it is the buyer's or the company's real default.
- Options so different in scope that the comparison says nothing.

## Next command

- The recommended option rests on an untested claim: `rocket challenge`.
- The comparison was for a gate: back to the stage command, which assembles the gate deliverable.
