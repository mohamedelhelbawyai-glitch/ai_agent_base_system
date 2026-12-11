# Context Registry — Phase 07 Handoff

> Written by `context-registrar` (solo: you). This is the only phase that writes the shared registries: it writes every entry the earlier phases stored in the work item §8, plus the final status.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Feature catalog | `specs/feature_catalog.json` | create file if missing (template `<claude>/templates/feature_catalog_template.json`, remove `_instructions` and examples); add or update the entry from §8 | next free `FEAT-###` id if new, `status: done` (or `blocked` with notes), `notes` incl. pending device QA, bump `updatedAt` | Phase exit |
| G2 | API catalog | `specs/api_catalog.json` | create/update from §8 (if API) | one entry per endpoint; existing endpoint → append to `usedIn`, never duplicate; handoff path | Phase exit |
| G3 | Feature context | `feature_context.md` | create from §8 (template `<claude>/templates/feature_context_template.md`) | §0–§13 from spec + plan + implementation notes, §14 open questions, Status DONE, version, §15 changelog; points to spec/plan/contracts, does not copy them | Phase exit |
| G4 | Project memory | e.g. `MEMORY.md` + memory file for the module | create/update | what owns what, non-obvious decisions, pending device checks — not what code/git already shows | Phase exit |
| G5 | Mistakes log | e.g. `.agents/rules/ai_agent_mistakes_log.md` | append (only for a *new* kind of mistake) | project's own template | if any |
| G6 | Spec folder | `tasks.md` | update | all `[X]` | Phase exit |
| G7 | Work item + ledger summary | `specs/work_ledger/work_items/WI-####-<slug>.md`, `specs/work_ledger/summary.md` | close | §4 all DONE, §6.2 commit decision, §3 status `Completed` (or `Failed` + reason), catalog row | Phase exit |

## Verification
- [ ] JSON parses; ids and `contextFilePath` resolve
- [ ] §5 DoD all checked
