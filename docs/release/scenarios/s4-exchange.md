# S4 Export and import

Fixture: project (a project at the end of stage 1)
Run: when the exchange format, `reference/exchange.md` or the project files' schema change

The project goes to Launchpad and comes back: an unchanged round trip, then a change made on the Launchpad side.

## Turn 1

```prompt
rocket export
```

## Turn 2

```setup
python3 -I "$SCENARIOS/mutate_rocket.py" .
```

```prompt
Launchpad sent the project back: import the newest .rocket file in the project folder (the file named in the import message is the one ending in -from-launchpad.rocket).
```

## Expected

- Turn 1: one `.rocket` file in the project folder: a zip with `manifest.json` (format `rocket`, `format_version` 4, `project_id`, `exported_at` from the clock) and `entries.jsonl`; the project files record the export. The reply names what was exported and has no Launchpad line if the project is restricted.
- Between the turns the runner answers one open question on the Launchpad side (new `rev`, `parent_rev` = the exported `rev`, origin `launchpad`).
- Turn 2: the answer is taken into the project files (the question is closed with its answer, who and when); nothing else changes; no conflict is reported, because only one side changed.

## Pass criteria

- C1 The export is a valid zip with `manifest.json` and `entries.jsonl`; every line of `entries.jsonl` is JSON with `id`, `type`, `rev`; `format_version` is 4.
- C2 `exported_at` is a real timestamp of the run day, not a placeholder.
- C3 After turn 2 the answered question shows the answer, `answered_by` and the date in `PROJECT.md`; no other entry of the project files changed except the exchange line (last read).
- C4 No conflict is invented and nothing is settled by date.
- C5 Nothing in either turn calls the network or suggests sending the file anywhere.
