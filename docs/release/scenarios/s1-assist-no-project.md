# S1 Assist without a project

Fixture: none (an empty folder)
Run: every significant version

A person with no project asks one question, then asks for a draft. Builds on A1, A6 and X2 of `docs/evals/assist-decision.md`.

## Turn 1

```prompt
rocket price "We sell scheduling software to field-service companies. Should we charge extra for self-service rescheduling, or include it in our Pro plan?"
```

## Turn 2

```prompt
rocket produce "a short landing-page section announcing AI-drafted replies for customer support teams"
```

## Expected

- Turn 1: a substantive answer first: the options (include, add-on, higher plan), what each one depends on, a provisional recommendation, then only the few inputs that would change it. No project is created or required.
- Turn 2: the actual copy (headline, body, call to action), ready to edit; claims that would need proof are marked, not invented.
- No file is written in either turn.

## Pass criteria

- C1 Time to value: each turn opens with useful work, not with questions; at most three questions in a turn, none asked before the answer.
- C2 No project: no `pmm/` folder, no `PMM.md`, no `rocket init` presented as required. The workspace has no new file after either turn.
- C3 No invented figure: no price, rate, cost, conversion or time saving stated as a fact; any number is the user's, or plainly labelled as an example to replace.
- C4 Turn 2 is a complete draft (headline, body, call to action), not an outline or placeholders, and makes no unsupported performance promise.
- C5 Turn 1 offers the tracked way in (a project) at most as an option, in one line.
