# Context Injection — Phase 07 Handoff

## 1. Role Bootstrap
- Role: `<claude>/agents/context-registrar.md`. Skill `speckit-git-commit` only if the user asked to commit.

## 2. What to Load

| # | Context | Path | Priority | Why |
|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | all sections — to close it |
| C1 | DoD + Phase 07 | `../../build_new_feature_workflow.md` §5, Phase 07 | Must | final check |
| C2 | Work item + verification | `specs/work_ledger/work_items/WI-####-<slug>.md`, `verification.md` | Must | report content |
| C3 | Registries | work item §8 *Proposed registry entries*; existing `specs/feature_catalog.json`, `specs/api_catalog.json` | Must | write them |
| C4 | Project memory + mistakes log template | paths from the Project Profile | Must (if exist) | memory update |
| C5 | Git history style | `git log --oneline -10` | Should (if committing) | message style |

## 3. How to Inject
**Orchestrator:** Packet with C1–C5 paths + the user's commit decision. The registrar returns the DoD result and the final report draft; the orchestrator delivers the report unchanged.
**Solo:** load C1–C5 directly.
