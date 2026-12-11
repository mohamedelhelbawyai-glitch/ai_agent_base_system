# Context Injection — Phase 04 Implement

> Load in this order. A missing **Must** item is a blocker; do not guess.

## 1. Role Bootstrap
- Implementer: orchestrator mode → the `codex` / `agy` implementer lane (§8 *Implementer*); solo or fallback → `agents/<stack expert>.md` (solo: adopt it).
- Skills: stack skills allowed by the profile; `dart-run-static-analysis` or equivalent — read after the context below.

## 2. What to Load

| # | Context | Path / source | Priority | Read how |
|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 resume point, §6, §7 |
| C1 | Workflow rules | `../../update_feature_workflow.md` §0, §6, this phase | Must | sections |
| C2 | `plan.md` / `tasks.md` | `<update-dir>/` | Must | full |
| C3 | Project profile | `specs/project_profile.md` | Must | Rules Digest, commands |
| C4 | Files to change | from `impact.md` | Must | full |

## 3. What NOT to Load
- `change_request.md` history; files outside the plan.
- Anything already in context from an earlier phase: do not read it again.

## 4. How to Inject
- **Solo:** read the items, then keep a brief of at most 10 lines: goal, facts, constraints, open questions.
- **Orchestrator:** the lane CLI never sees this conversation, so the brief must stand alone: goal, tasks, paths (with line ranges where possible), `writeAllowlist`, profile commands, acceptance command. Never paste whole files.

## 5. Readiness Check
- [ ] All **Must** items loaded and noted for the work item §5
- [ ] No contradiction between inputs (else blocker)
