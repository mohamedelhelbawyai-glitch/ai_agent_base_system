# Context Registry — Phase 03 Plan

> Record only facts produced or confirmed in this phase. Writer: the agent (solo) or the orchestrator (orchestrator mode), in one batch at phase exit.

## 1. What to Register

| # | Registry | Path | Fields to write |
|---|---|---|---|
| G1 | Work item | `specs/work_ledger/work_items/` | §4 phase row and resume point, §5 context and artifacts, §6 decisions, §7 blockers |
| G2 | Ledger summary | `specs/work_ledger/summary.md` | status, current step, updated |
| G3 | Feature catalog | — | not written now; in-progress status lives in `summary.md`, the catalog is updated in Phase 06 |

## 2. How to Write
1. Read the file first; update by stable id, never duplicate.
2. Point to artifacts by path; do not copy them.
3. Keep JSON valid; bump `updatedAt`.
4. Orchestrator mode: timing follows workflow §11 (entries are batched).

## 3. Verification
- [ ] Every row written, or N/A with reason
- [ ] Files parse and links resolve
