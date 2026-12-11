# Context Registry — Phase 04 Tasks

> Written by the orchestrator (solo: you) in one batch at phase exit. Rows whose action says **propose** are not written now: store the entry in the work item §8 *Proposed registry entries*; `context-registrar` writes it in Phase 07.
> Authors never write these files directly.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | §4 row + verdict; §5 sources; §8 *Coverage matrix*; `speckit-analyze` findings + how fixed | Phase exit |
| G2 | Feature context | `feature_context.md` | **propose** | §13 acceptance criteria ↔ task IDs (links only) | Phase exit |

## How to Write
- Matrix as a table; LOW findings left open are listed, not hidden.

## Verification
- [ ] Matrix has no uncovered ID
- [ ] Phase 04 row = DONE
