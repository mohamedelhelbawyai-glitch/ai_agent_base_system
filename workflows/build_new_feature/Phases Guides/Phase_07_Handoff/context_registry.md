# Context Registry — Phase 07 Handoff

> Written by `context-registrar`.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Feature catalog | `specs/feature_catalog.json` | update | `status: done` (or `blocked` with notes), `notes` incl. pending device QA, bump `updatedAt` | Phase exit |
| G2 | API catalog | `specs/api_catalog.json` | update (if API) | final `usedIn`, handoff path | Phase exit |
| G3 | Feature context | `feature_context.md` | update | Status DONE, version, §15 changelog | Phase exit |
| G4 | Project memory | e.g. `MEMORY.md` + memory file for the module | create/update | what owns what, non-obvious decisions, pending device checks — not what code/git already shows | Phase exit |
| G5 | Mistakes log | e.g. `.agents/rules/ai_agent_mistakes_log.md` | append (only for a *new* kind of mistake) | project's own template | if any |
| G6 | Spec folder | `tasks.md` | update | all `[X]` | Phase exit |
| G7 | Work item + ledger summary | `specs/work_ledger/work_items/WI-####-<slug>.md`, `specs/work_ledger/summary.md` | close | §4 all DONE, §6.2 commit decision, §3 status `Completed` (or `Failed` + reason), catalog row | Phase exit |

## Verification
- [ ] JSON parses; ids and `contextFilePath` resolve
- [ ] §5 DoD all checked
