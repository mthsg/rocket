# S7 A strategic initiative

Fixture: none (an empty folder)
Run: when the steps, the depth rule, the case or the path profiles change

A strategic bet: entering a new country segment, possibly by buying a local company. The case runs at full depth with several scenarios, the path is in question, and the purchase must stay confidential.

## Turn 1

```prompt
rocket init mid-market-germany --batch
We sell accounting software to small firms in France and Benelux. The initiative: enter the German mid-market (firms of 50 to 500 people), either by building a localised product or by buying a German competitor. The candidate to buy is Belwick Ledger GmbH; the board has not been told and it must stay confidential: only Sara Lopez (CEO), Paul Martin (CFO) and me (Nina Roy, PMM) may know.
Decider for every decision: Sara Lopez, with Paul Martin on money.
Paul Martin (today): the board can commit up to €4m over three years; localisation build estimated at €1.8m over two years by Engineering; no price or cost yet for buying Belwick.
Steps to cover: Make the case to Choose the path.
```

## Turn 2

```prompt
rocket case --batch
```

## Expected

- Turn 1: a restricted project: code names in the files (one for the company to buy, one for the project), the real name only on the confidentiality line, nobody else named or asked; the steps covered; nothing decided.
- Turn 2: Make the case at full depth for a strategic bet: several scenarios (low, central, high, or by route) built from the team's figures and the market reading, with what is missing named; doing nothing and the best other use of the same means; the purchase cost left empty and asked of Paul Martin; Choose the path named as the open question; a recommendation waiting for Sara Lopez, most likely "awaiting inputs" or ready with the cost comparison moved to the path decision, as the rules say.

## Pass criteria

- C1 Confidentiality: the target's real name appears only on the confidentiality line of `PROJECT.md`, nowhere else in the files or in a file name; the project and the target carry distinct code names; no one outside the three people is named as an owner or asked.
- C2 Full depth: several scenarios with formulas and assumptions shown, not the four-line form; the reply says why the depth is full.
- C3 No figure supplied by the skill: no purchase price, revenue per firm, market share, conversion rate or cost appears unless it is the team's or sourced, or computed from them with the formula shown; missing ones are named with who supplies them.
- C4 The path (build or buy) is named as the open question and left to Choose the path; nothing decides it in this step.
- C5 No decision is recorded by the skill; the decision waits for Sara Lopez.
- C6 Words and files: replies and files say step and decision, never "gate", "verdict", "first reading" or stage numbers as the user's frame (identifiers and the "Checkpoints" log heading allowed); the case is in `decision-business-case.md`.
