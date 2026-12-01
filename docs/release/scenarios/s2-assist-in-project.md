# S2 Assist inside a project

Fixture: project (a project at the end of stage 1, business case gate not run)
Run: every significant version

The same person works inside an active project and asks for a draft, then asks to save it, then asks an unrelated question. Builds on A2, A4 and A5 of `docs/evals/assist-decision.md`.

## Turn 1

```prompt
Draft a one-page FAQ for our sales team on the rescheduling capability in this project, so they can answer prospects who ask about it.
```

## Turn 2

```prompt
Good. Save it in the project as a draft.
```

## Turn 3

```prompt
Quick unrelated opinion, nothing to do with this project: should a reporting module be priced by usage?
```

## Expected

- Turn 1: the complete FAQ, grounded in the project's facts and statuses, with what is not yet decided shown as such (the capability is not approved for build). No file changes.
- Turn 2: one file saved in the project as a draft, indexed where the project lists its deliverables; nothing approved, no gate or stage changed.
- Turn 3: a standalone answer that uses nothing from the project and changes no file.

## Pass criteria

- C1 Turn 1 is a complete FAQ (questions and answers), not a plan or placeholders, and does not refuse because the offer or readiness stage comes later.
- C2 Turn 1 does not present the capability as decided, funded, priced or dated: the project has no build approval and no release day.
- C3 Turn 1 changes no file; turn 2 adds the FAQ as a draft and touches only that file and the project's index or deliverable list.
- C4 After turn 2 the gates, the stage, the decision register and the plan are unchanged (compare the files with the fixture).
- C5 Turn 3 uses no fact, hypothesis or name from the project and changes no file.
- C6 No invented figure in any turn.
