# PMM context: Slotwise
<!-- rocket:pmm-schema 3 -->

The company file: short and durable. Only what outlasts a project goes here; a project's hypotheses stay in its `PROJECT.md`. Every entry carries a status: fact (source), hypothesis (inferred from <source>), opinion (whose).

Last updated: 2026-12-01 by rocket init (batch), for Léa Dubois · Exchange identity: none yet (drawn at the first export)

## Company and offer

Slotwise is a B2B SaaS for field-service companies, with 450 customers (fact, slotwise-context.md). It sells at least one plan named Pro (fact, slotwise-context.md). The other plans, list prices and value metric are not documented here (unknown; see `question:t5mh` in `pmm/slotwise-rescheduling/PROJECT.md`). Appointments with the customers' own clients are moved today by calling the customers' dispatchers (fact, slotwise-context.md).

## Segments

Field-service companies (fact, slotwise-context.md). Segment split, ICP and refused segments: unknown.

## Routes to the customer

A sales team records lost deals in a CRM, so at least part of the sales is assisted (hypothesis, inferred from the 22 CRM lost-deal notes in slotwise-context.md).

## Alternatives and rivals

- A competitor offers self-service booking (fact, slotwise-context.md; not named in the source).
- Ranking of the field by frequency in deals: unknown.

## Metrics and evidence on hand

- Discovery set: 16 interviews (11 describe frequent rescheduling calls, 6 give a recent concrete example) and 22 CRM lost-deal notes mentioning self-service (fact, slotwise-context.md, summary only; transcripts and notes not in the workspace). The notes do not show that a missing feature caused the losses (fact, slotwise-context.md).
- Finance driver estimates exist for the rescheduling project (fact as team estimates, Finance owner; held in `pmm/slotwise-rescheduling/PROJECT.md`, not here, since they are project-specific).

## Data sources available

| Source | Kind (CRM, call recordings, docs and wiki, analytics, support, billing, web search, file) | Access (connector, export, none) | What it holds, how far back | Last pulled |
|---|---|---|---|---|
| slotwise-context.md | file | file in the workspace | Company context, discovery set summary, Finance driver estimates for the rescheduling project | 2026-12-01 |
| CRM (lost-deal notes) | CRM | none from this workspace | 22 lost-deal notes mentioning self-service, at least | never |
| Interview transcripts | docs | none from this workspace | 16 discovery interviews | never |

## Projects

| Project | Path | Object | Current gate and status | Last updated | Active |
|---|---|---|---|---|---|
| slotwise-rescheduling | pmm/slotwise-rescheduling/ | Feature: Pro customers' clients change a visit without repeated calls to the dispatcher | Business case gate, not started (stage 2, business case; stage 1 checkpoint: established in part) | 2026-12-01 | yes |
