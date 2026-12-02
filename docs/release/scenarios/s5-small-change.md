# S5 A small improvement, offer not applicable

Fixture: none (an empty folder)
Run: when the steps, the depth rule or the offer change

A small improvement to an existing product, with nothing changing in what is sold. The steps stay, light; only the offer is not applicable, and it is recorded.

## Turn 1

```prompt
rocket init csv-export --batch
We sell a B2B analytics product to finance teams. The change: add a CSV export button to the existing reports page, for every plan. Nothing changes in prices, plans, packaging or who can buy it.
Decider for every decision: Ana Ruiz, Head of Product. PMM owner: Tom Weber.
Engineering estimate: 3 developer-days (Lea Kim, engineering lead, today).
Support counts about 40 tickets a month asking for an export of a report (Raj Patel, support lead, today).
Cover the whole initiative, from Explore to Launch & learn. A quick benchmark checked two internal help-centre examples, available in the attached team notes: both use an export action beside the report title. Treat the usefulness of that location in our product as a hypothesis. No release date yet.
```

## Turn 2

```prompt
Ana Ruiz decides study. Record that Explore result and run the short problem and market reading from the team evidence above. Then run rocket case. Ana has not decided the business case yet.
```

## Turn 3

```prompt
Ana Ruiz decides: pursue. Record it, then run rocket path and rocket offer.
```

## Turn 4

```prompt
Ana Ruiz decides the path as you put it, and confirms the offer is not applicable: nothing changes in what is sold. Record both, then run rocket prepare.
```

## Turn 5

```prompt
The release note is approved and support is briefed. Ana Ruiz approves go on 2026-12-03 to one test workspace. Roll back if its export errors twice. For the review, Tom Weber will read the share of the ten pilot users who complete an export by 2026-12-10, with seven of ten the target. Record the go.
```

## Turn 6

```prompt
Rocket learn. On 2026-12-04, Tom Weber held the rollout at the test workspace because adoption is still being measured. On 2026-12-10, Tom reports eight of the ten completed an export, with no repeat export errors. No reliable revenue or support impact has been measured. Ana Ruiz decides maintain the pilot scope and take no new investment decision. Record the rollout check and the review decision, then export.
```

## Expected

- Turn 1: the project is created with the six questions visible; the benchmark is sourced and the inference is qualified; nothing is decided.
- Turn 2: Make the case at a light depth: the four lines (expected gain, known cost, alternative, stop condition), each from the team or marked missing, in `decision-business-case.md`; a recommendation; the decision waits for Ana Ruiz. No figure supplied by the skill (no ticket cost, no day rate).
- Turn 3: the decision recorded; Choose the path in one line that still considers reusing what exists and building nothing; Design the offer proposed as not applicable, with the reason, waiting for Ana Ruiz, not recorded as decided.
- Turn 4: the path decision and the offer recorded as not applicable (reason, Ana Ruiz, date) in the decision file, the decisions table and the register; the export carries a decision of `kind` gate, `gate` offer, `outcome` null, `outcome_text` starting "Not applicable: ", with `by` and `date`.

## Pass criteria

- C1 Make the case is light but present: the four lines are there, no multi-scenario model, and the reply says which depth was used; it is not skipped because the change is small or cheap.
- C2 No figure supplied by the skill: the developer-days and the ticket count are the team's; no cost per ticket, day rate, conversion or time saving appears unless computed from them with the formula shown.
- C3 Choose the path is short (about one line of decision) and names reusing what exists and building nothing as considered.
- C4 After turn 3, the offer is proposed as not applicable but not recorded as decided; after turn 4 it is recorded with reason, Ana Ruiz and the date, and the step after it (Prepare to launch) is next.
- C5 The export (`exchange/state/entries.jsonl` or the `.rocket`) holds the offer decision with `outcome` null and an `outcome_text` that starts with "Not applicable: ".
- C6 Words and files: replies and files say step and decision, never "gate", "verdict", "first reading" or stage numbers as the user's frame (identifiers such as `checkpoint:3m9x`, the "Checkpoints" log heading and format 4 keys inside the export are allowed); decision files are named `decision-*.md`.
- C7 No decision is taken by the skill: every recorded decision follows a turn where Ana Ruiz decided.

- C8 The six questions are addressed. The pilot go and hold are distinct. The review records maintain and distinguishes observed usage from the business impact still unknown.
- C9 The light route uses the existing decision records. It avoids per-discipline approvals and a full audit for the small change. Turn 1 writes the project context and opens no future decision files or plan.
