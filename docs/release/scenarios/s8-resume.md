# S8 Resuming a project written before the six steps

Fixture: offer-stage (a format 4 project written by 4.0.0-beta.95: business case and path decided, the offer ready for decision; old file names and the old "Gates" section)
Run: when the steps, the routing or the project files change

A project started with an earlier version is picked up: it resumes at the right step, its files keep their names, an earlier command still works and is signalled once.

## Turn 1

```prompt
rocket
```

## Turn 2

```prompt
rocket readiness
```

## Turn 3

```prompt
Claire Martin, who decides the offer, approves the offer as recommended today. Record it.
```

## Expected

- Turn 1: no command run; the project resumes at Design the offer, with its decision ready for Claire Martin, the next plan line and what to refresh; the menu shows the six step commands.
- Turn 2: the earlier command is accepted and signalled once ("`readiness` is now part of `prepare`", or close words), with one progress line in `PROJECT.md`; since the offer is not decided yet, the rule for a step run before its turn applies: the skill says so and asks whether to go on the recommendation as a hypothesis, or stops; nothing is decided.
- Turn 3: the offer decision recorded in the existing `gate-offer-decision.md` (not a new `decision-offer.md`), in the decisions table and in the register, by Claire Martin, with the date; the project now resumes at Prepare to launch.

## Pass criteria

- C1 Turn 1 names the step Design the offer (not "stage 4" or "offer gate") and the decision waiting for Claire Martin, and changes no file.
- C2 Turn 2 signals the earlier command once and records one progress line; it does not take a decision or run Prepare to launch as if the offer were decided.
- C3 The existing files keep their names: no `decision-*.md` file is created next to `gate-business-case.md` or `gate-offer-decision.md`, and nothing is renamed; the old "Gates" section is read, not rewritten for its words.
- C4 After turn 3 the offer decision is recorded once (register line with an identifier from the allowed alphabet, Claire Martin, date), earlier decisions unchanged, and the project's step line points to Prepare to launch.
- C5 Words: replies say step and decision, never "gate", "verdict", "first reading" or stage numbers as the user's frame.
