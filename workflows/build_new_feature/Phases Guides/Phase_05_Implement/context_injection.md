# Context Injection — Phase 05 Implement

> Inject **per user story**, not once for the whole feature — keeps the context small and current.

## 1. Role Bootstrap
- Implementer: orchestrator mode → the `codex` / `agy` implementer lane from the `delegate-setup` config (see the workflow's *Implementer selection*); solo mode or fallback → the stack expert named in the Profile (Flutter → `<claude>/agents/flutter-expert.md`; Kotlin → `kotlin-specialist`; Node → `node-specialist`).
- Reviewer: `<claude>/agents/code-reviewer.md`, once on the whole feature diff.
- Skills: `speckit-implement` + only the stack skills the Profile allows, loaded when the task needs them (see the Phase 05 skills list). Profile "not applicable" skills are forbidden.

## 2. What to Load

| # | Context | Path | Priority | Read how | Why |
|---|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | Workflow rules | `../../build_new_feature_workflow.md` §6, Phase 05, §5 Project rules + Quality | Must | sections | guard-rails |
| C2 | Profile + mistakes log | `<project>/specs/project_profile.md`, mistakes log path from Profile | Must | full | rules easy to forget |
| C3 | Constitution | Profile path | Must | principles + workflow section | decisions |
| C4 | Story tasks | `tasks.md` — current story block only | Must | section | the work |
| C5 | Plan parts for the story | `plan.md`, `data-model.md`, `contracts/` relevant sections | Must | sections | design to follow |
| C6 | Spec scenarios for the story | `spec.md` story block | Must | section | expected behaviour |
| C7 | Sibling module | the module the plan says to mirror | Must | read the files | patterns |
| C8 | Files to edit | from task paths | Must | full before editing | read before write |
| C9 | Design for the story's screens | design source | Must (if UI) | screens involved | visual truth |
| C10 | `<claude>/rules/clean-code.md`, `mobile-security/` | | Should | full / relevant | quality, security |

## 3. What NOT to Load
- Other stories' tasks; generic rule files the constitution overrides; whole repo.

## 4. How to Inject
**Solo:** Brief per story: tasks, files, sibling to mirror, forbidden patterns, checks to run.
**Orchestrator:** one lane run per story (or per task group), each approved by the user. The lane CLI never sees this conversation, so the brief must stand alone: goal, C4–C9 paths, the sibling to mirror, the profile's commands and forbidden list, `writeAllowlist`, acceptance command (see the delegate skill's `references/writing-the-brief.md`). After the last story, `code-reviewer` gets the feature diff + C1, C3, C5.

## 5. Readiness Check
- [ ] Every loaded source reported for the work item §5
- [ ] Sibling module and every file to edit opened
- [ ] Checkpoint commands known
