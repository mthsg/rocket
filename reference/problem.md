# problem: stage 1, problem and market

Apply [lifecycle controls](lifecycle.md) first, including the final authority and evidence check. For existing products the retrospective route takes precedence over new-launch defaults.

For decisive evidence, separate the existence of internal work, exposure, customer behaviour and the outcome for the customer. Compare observed alternatives with the status quo. Split segments with different buyers or economics. Record conflicting sources and the boundary of each inference under [the decision protocol](gates.md).

`rocket explore` on a project past the intake (earlier `rocket problem`) runs the rest of Explore (step 1, stage 1). It ends on the reading of the problem (established, established in part, not established), recorded as progress within Explore, with no decision file and no decider; to the user, say "Explore" and "progress", never "checkpoint" or "stage 1". Run it with the protocol of [gates.md](gates.md). Of [objects.md](objects.md), read only the section of the project's object, and of its path when it is to buy or to partner.

## The stage

**The question.** Is there a problem worth sizing? Who has it, in which situation, how hard it bites, what they do today instead, and who would pay to have it solved.

**Comes in with** the triage card or the project scope. **Leaves with** the one-hour draft and what it could not answer, the field read, the buying table, the eligible base, the first use case, and a checkpoint in `PROJECT.md`: the problem is established, or it is not.

<!-- @generated roles -->
- **Lead**: `market` (eligible base by segment, the dated reason it matters now, where margin sits), `compete` (the whole field ranked, doing nothing included; what lost and hesitant buyers say), `buyers` (who signs, uses, blocks, recommends; the trigger; fit with our customers).
- **Contribute**: `distribute` (do our routes reach these people at all).
- **Not yet**: `position`, `message`, `price`, `launch`, `demand`, `land`, `expand`, `loop`, `invest`.
<!-- @end roles -->

Name the **first use case**: the one situation, for the one kind of customer, the project will be judged on first. The others wait.

**Ends on a checkpoint, not a gate**: the problem is established, established in part (say what is missing and whether stage 2 can start on it), or not. If the problem is not established (no eligible base, no intensity, nobody who would pay), say so and recommend to stop or reshape without building the worth-it test: sizing a problem nobody has is wasted precision.

**Traps.** Describing the market by its total size instead of who is eligible; a persona portrait where a negotiation map is needed; taking stated interest for a need; skipping the customers who left or chose something else; a first draft polished in private instead of shown and corrected.

## How it runs

### Step 0: the one-hour draft

After step 1 of the protocol of [gates.md](gates.md) (load the project, first line) and before the field work, write the one-page draft of [templates/draft.md](../templates/draft.md), in `pmm/<project>/draft.md`, listed in the deliverables index. Stage 0 decided the idea deserves a study; the draft decides what the study looks at. Start from the triage card and its reading: what they already answer is carried over with its status, never asked again. The card's open questions and what it must learn first enter the ranking below, and are not repeated in "Questions for you".

For a light change, answer in the project trace and aim to finish Explore within its short time budget. Expand into the seven-line draft when the opportunity needs deeper work. The draft takes about an hour and covers: the change and its measure, who has it, why us, the announcement, what would have to be true, the chain to profit, first moves (what each asks is in the template). Every answer carries a status: **known**, with its source; **guess**, labelled opinion; **unknown**, with what would settle it. One status word per line, first in its cell: when parts of a line differ (a change guessed, a measure unknown), the line takes the weakest (unknown, then guess, then known) and the cell names each part. Each line stands on its own: write what would settle it in full, not "as in line 7". The skill structures and asks; it never fills a figure. A measure with no baseline from the team stays empty, and so does its target. A count of traces with no period (lost deals, tickets) is evidence for line 2, not a baseline.

- **Interactive**: ask the lines in one message, then write what the answers give. Do not polish a line the team could not answer: leave it unknown.
- **Batch**: fill each line from the files and the request, each with its status, and leave the rest unknown.

**What it could not answer is the output.** Rank the unknown and guessed lines by what would end the study early (a condition of line 5 that fails, a weakest link of line 6 that breaks, nobody at line 2), each with its cheapest evidence, where to get it and who. They open the plan of stage 1: one plan line each, in `plan.md`, before the disciplines run, with one owner (other suppliers named in the cell) and where to get the evidence in the deliverable cell. A line that waits for an input from the team is typed input, under the discipline that will use it. Step 3 of the protocol then runs the audit only for what the draft did not cover, and keeps these lines.

**Shown, then corrected.** Show the draft to whoever brought the idea and whoever owns the roadmap, with one question: "where is it wrong?" Record their answers in their words, dated, in the draft. An answer that changes a line gives a new dated version. In batch, the question goes to "Questions for you" with the two names; nothing is recorded as their answer until they give it.

**Versions.** Write the line "Stage 1 draft" in `PROJECT.md` with the current version and its date. The draft is re-read at the stage 1 checkpoint and at the stage 2 gate ([case.md](case.md)): revised, never rewritten from zero, each version dated in the draft and the line updated. Its "Versions" section is its "Changes" section. A guess carried into a working hypothesis that proves wrong is withdrawn as any figure is (SKILL.md, "Evidence rules").

### Steps 2 to 5

Follow steps 2 to 5 of the protocol of [gates.md](gates.md): load the project, show the lines of the plan that serve this stage, run the disciplines that lead it, each with its own reference, and write a checkpoint after each. Then propose the stage's checkpoint, re-read the draft and revise it with what the stage found, write the checkpoint in `PROJECT.md` (the line "Stage 1 checkpoint", with the first use case and what is missing), and move the project's stage line to 2.

**Problem first.** Before any sizing, read whether the market is there and whether it fits the target customers (conditions 1 and 3 of the business case, [case.md](case.md)). If the problem is not established (no eligible base, no intensity, nobody who would pay), write that checkpoint in `PROJECT.md` and recommend to stop or reshape without building the worth-it test. The checkpoint needs no decider.
