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
Steps to cover: from Make the case to Prepare to launch. No release date yet.
```

## Turn 2

```prompt
rocket case
```

## Turn 3

```prompt
Ana Ruiz decides: pursue. Record it, then run rocket path and rocket offer.
```

## Turn 4

```prompt
Ana Ruiz decides the path as you put it, and confirms the offer is not applicable: nothing changes in what is sold. Record both, then rocket export.
```

## Expected

- Turn 1: the project is created with its steps covered; nothing is decided.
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
