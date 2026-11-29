# Context Registry — Phase 05 Implement

> Written by `context-registrar` from the entries the phase author proposes. Authors never write these files directly.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Tasks | `tasks.md` | update | `[X]` per finished task | each task |
| G2 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | per story: §4 sub-row + checkpoint results, §5 files read + produced, §6.1 deviations from plan, §6.2 escalation answers, Resume point (next task id) | each story |
| G3 | Feature context | `feature_context.md` | update | changed flows/states/rules, file locations of the module | each story |

## How to Write
1. Deviation = what changed, why, who approved.
2. The implementer returns G2/G3 entries; `context-registrar` writes them.

## Verification
- [ ] Every finished task checked; no unchecked task without a deferral note
- [ ] Phase 05 row = DONE
