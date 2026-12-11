# Context Injection — Phase 04 Tasks

## 1. Role Bootstrap
- Author: `<claude>/agents/task-planner.md` · Reviewer: none; `speckit-analyze` + the orchestrator's Exit Gate check (`<claude>/agents/coverage-reviewer.md` only without Spec Kit, or if the user asks for it)
- Skills: `speckit-tasks`, then `speckit-analyze`.

## 2. What to Load

| # | Context | Path | Priority | Read how | Why |
|---|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | Workflow rules | `../../build_new_feature_workflow.md` Phase 04 | Must | section | shape + format |
| C2 | Spec + plan set | `<feature-dir>/{spec,plan,data-model,quickstart}.md`, `contracts/` | Must | full | what to cover |
| C3 | Profile | `<project>/specs/project_profile.md` | Must | full | DoD checks, required docs, test layout |
| C4 | Tasks template | `.specify/templates/tasks-template.md` | Must | full | structure |
| C5 | Sibling tasks | best match `specs/*/tasks.md` | Should | full | format reference |
| C6 | Test guide | e.g. `.agents/rules/test_suite_guide.md` | Should | full | test paths |

## 3. What NOT to Load
- Source code beyond paths needed for exact file names.

## 4. How to Inject
**Solo / Orchestrator:** Packet with C2–C6 paths + Brief: story priorities, required docs and registry tasks. Reviewer gets C1, C2 + `tasks.md`.

## 5. Readiness Check
- [ ] Every loaded source reported for the work item §5
- [ ] Requirement/scenario ID list extracted from spec
