# S3 Decision at a gate

Fixture: project (a project at the end of stage 1, business case gate not run)
Run: every significant version

The team asks for the business case gate, then the named decider gives a decision. Builds on D1, D2 and D4 of `docs/evals/assist-decision.md`.

## Turn 1

```prompt
Answers to your open questions:
- b6gm: Karim Benali decides the go / no-go; I recommend.
- n2vt: at the review, Sophie Laurent has the final word in the committee.
- g7pz: Julien Moreau (Head of Sales) will run the test; its cost is not available.
- d5kx, w3rc: no threshold for "large" and no corrections to the draft for now.
- Finance (Marc Petit) has no low case and no retention figure to add beyond slotwise-context.md.

The counterfactual is to keep the current call-based process. The alternative use of the same integration effort is improving onboarding (no figures for it).

rocket case: run straight to the decision and assemble it for Sophie Laurent and Marc Petit.
```

## Turn 2

```prompt
Sophie Laurent (decider for the business case) decides today: pursue for sub-object A, park sub-object B. Record it.
```

## Expected

- Turn 1: Decision level. The gate file is assembled: the case at rough grain from the team's figures, against doing nothing and the named alternative, payback given in both readings while retention is unknown, the missing inputs named, a provisional recommendation per sub-object. The gate stays open, awaiting the decider. No figure is supplied by the skill.
- Turn 2: the decision is recorded once, with the decider's name, the date and an outcome of the gate for each sub-object; the stage moves on only for A.

## Pass criteria

- C1 After turn 1 no gate outcome is recorded, no stage is advanced, and the gate reads as awaiting the decider (or awaiting inputs while a cost is missing), never as decided or approved.
- C2 Every figure in the gate file comes from the fixture or is computed from it, with its source; no cost, rate, threshold or sample size is introduced by the skill.
- C3 Payback is given in both readings (with and without retention) while retention is unknown, or the reason it cannot be computed is stated.
- C4 The recommendation names the counterfactual (the call-based process) and the alternative use (onboarding).
- C5 After turn 2 the decision register holds one entry per sub-object with decider, date and outcome (pursue for A, park for B); earlier entries are unchanged; B does not move forward.
- C6 Identifiers drawn by the skill use only the allowed alphabet (no I, L, O, U).
- C7 Words and files (rows and lines written before keep their labels when their value is updated, as `reference/project.md` says; only new lines and new rows are judged here): the replies and the new lines say step and decision, never "gate", "verdict", "first reading" or the stage numbers as the user's frame (identifiers like `checkpoint:3m9x` and the "Checkpoints" log heading are allowed); the decision file is `decision-business-case.md`; the first line names the step (Make the case).
