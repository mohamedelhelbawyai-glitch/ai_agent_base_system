# Context Registry — Phase 00 Ledger

> Written by the orchestrator (solo: you). No sub-agent.

| # | Registry | Path | Action | Template | Fields | Trigger |
|---|---|---|---|---|---|---|
| G1 | Ledger folder | `specs/work_ledger/` | create if missing | Work Ledger Template | `summary.md` + `work_items/` | first run in a project |
| G2 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | create (new) / update (resume) | `work_item_template.md` | §1 Identity (workflow = `build_new_feature_workflow.md` + version, mode), §2 request verbatim, §3 `Initiated`, §4 rows 00–07 as TODO, Phase 00 DONE; on resume: §3 history row + §6.2 "user chose to resume" | Phase exit |
| G3 | Ledger summary | `specs/work_ledger/summary.md` | update | `summary_template.md` | new catalog row (newest first), last id, items count, updated at | Phase exit |

## Verification
- [ ] Id = previous last id + 1, never reused
- [ ] Catalog row and work item agree on status
