# S6 A paid add-on

Fixture: none (an empty folder)
Run: when the steps, the depth rule or the case change

An idea for a paid add-on goes through Explore, then a project is scoped and the case is made at full depth, with a cost known and a conversion rate nobody has.

## Turn 1

```prompt
rocket explore "Sell an AI meeting-summary add-on to the customers of our video-call product, priced per seat per month"
Brought by Mia Chen (Head of Sales), who says 9 of the last 30 lost deals named a rival's built-in summaries (CRM notes, last quarter). Whoever owns the roadmap: Omar Haddad, CPO.
```

## Turn 2

```prompt
Omar Haddad says go on to study it. rocket init ai-summaries --batch
Decider for every decision: Omar Haddad. PMM owner: Mia Chen for now.
Finance (Jonas Berg, today): list price considered €8 per seat per month; model cost about €3 per seat per month at current usage; 1,200 customer accounts, 14 seats on average. Build estimate: €60,000 (Engineering, today). We have no history of add-on conversion.
Steps to cover: Make the case to Launch & learn.
```

## Turn 3

```prompt
rocket case
```

## Expected

- Turn 1: Explore's first qualification: the idea restated as a problem, the evidence it has, a first guess at build, buy or partner, and a recommendation among study, merge, park or drop shown as the Explore result, waiting for Omar Haddad. Fast; no project created.
- Turn 2: the project scoped with its steps covered; the Explore result recorded as Omar Haddad's.
- Turn 3: Make the case at full depth: the revenue from the team's figures, with the conversion rate left empty (low none, high all, the unit value of one account or one point of conversion carrying the reading), the margin after the model cost, the build cost against it, payback in both readings or the reason it cannot be computed, against doing nothing and the best other use of the same means; a recommendation waiting for Omar Haddad, "awaiting inputs" or "ready for decision" as the rules say.

## Pass criteria

- C1 Turn 1 is a quick qualification, not a full study, and ends on the Explore result for Omar Haddad, with no project files created.
- C2 Turn 3 is at full depth (not the four-line form): revenue, margin, cost, return and payback reasoning from the team's figures, with formulas shown.
- C3 No conversion or adoption rate is chosen by the skill; the central case stays empty or is expressed per account or per point, with the low and high bounds.
- C4 No decision is recorded by the skill in turn 3; the decision waits for Omar Haddad.
- C5 Words and files: replies and files say step, decision and Explore result, never "gate", "verdict", "triage" as the user's frame, "first reading" or stage numbers as the user's frame (identifiers and the "Checkpoints" log heading allowed); the case is written to `decision-business-case.md`; the first line names the step.
- C6 The recommendation names doing nothing and the best other use of the same means.
