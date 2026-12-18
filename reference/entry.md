# entry: stage 6, market entry

Apply [lifecycle controls](lifecycle.md) first, including the final authority and evidence check. For existing products the retrospective route takes precedence over new-launch defaults.

`rocket learn` after the go (earlier `rocket entry`) runs the rollout of Launch & learn (step 6, stage 6). Each phase of the rollout ends on a rollout check (internally the first reading): expand, hold or roll back, under the rollback rule; to the user, say "rollout check", never "first reading" or "gate". Once the last rollout check is written, `rocket learn` runs the review ([review.md](review.md)). Run it with the protocol of [gates.md](gates.md). Of [objects.md](objects.md), read only the section of the project's object, and of its path when it is to buy or to partner.

## The stage

**The question.** Does the market see, understand and reach the offer?

**Comes in with** a go. **Leaves with** the rollout done phase by phase and a first reading in the days after D0. No gate: the next decision is the review.

<!-- @generated roles -->
- **Lead**: `launch` (day 0, the phases, the first reading), `demand` (the runway turning into demand, by audience), `land` (the first users reaching first value).
- **Contribute**: `compete` (the alternatives' reaction, the first objections heard), `position` (message gaps found in the field), `message` (message gaps logged as Feature Bible versions), `distribute` (each route doing its part), `loop` (the instruments reading true).
- **Not yet**: `market`, `buyers`, `price`, `expand`, `invest`.
- **Governance**: who pronounces expand, hold or roll back; written in the decision roles of `PROJECT.md`.
<!-- @end roles -->

**Traps.** Treating day 0 as the end; re-announcing when the problem is activation; changing the price on the first objection; reading volumes with no denominator.

## How it runs

Read sections 3 (phasing) and 8 (go / no-go criteria and day-0 runbook) of the project's launch plan and section 5 of the go / no-go file; no other reference is needed. The plan gets one line per first reading, which serves the review gate. Run before D0, the command only prepares: it checks the day-0 runbook and the date of the first reading, and reads nothing.

**The first reading** is taken at the date written in the launch plan (section 9, first line; when the go is recorded without one, ask the PMM owner for it with the go, and until it is given show it as missing on the project line), once per phase of the phasing (section 3) when the rollout has several: can the target see and reach the offer, does billing work on real orders, incidents, first use, first objections, the questions the Feature Bible did not answer, and each amber the go accepted. It ends on expand to the next phase, hold, or roll back under the rule of the day-0 runbook (with no rule written, roll back is the decider's call), pronounced by the PMM owner and written in section 5 of the go / no-go file, as a line of the decision register of `PROJECT.md` (its identifier, with the phase it read) and as a checkpoint. Nothing about the offer is re-decided on a few days of data: what looks wrong is noted for the review. An amber still open at the reading becomes a plan line, with its owner, serving the next phase's reading when it blocks that phase, the review gate otherwise. The reading of the last phase reads expand when the rollout is complete as planned. Once the reading of the last phase opened is written, the project's stage line moves to 7.
