# Context Registry — Phase 05 Implement

> Written by the orchestrator (solo: you) in one batch at phase exit. Rows whose action says **propose** are not written now: store the entry in the work item §8 *Proposed registry entries*; `context-registrar` writes it in Phase 07.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Tasks | `tasks.md` | update (by the implementer, part of the deliverable) | `[X]` per finished task | each task |
| G2 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | per story: §4 sub-row + checkpoint results, §5 files read + produced, §6.1 deviations from plan, §6.2 escalation answers, Resume point (next task id) | each story |
| G3 | Feature context | `feature_context.md` | **propose** | changed flows/states/rules, file locations of the module | each story |

## How to Write
1. Deviation = what changed, why, who approved.
2. The implementer (lane or agent) reports G2/G3 facts in its reply; the orchestrator writes G2 and stores G3 in the work item §8.

## Verification
- [ ] Every finished task checked; no unchecked task without a deferral note
- [ ] Phase 05 row = DONE
