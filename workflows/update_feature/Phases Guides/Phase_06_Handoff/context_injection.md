# Context Injection — Phase 06 Handoff

> Load in this order. A missing **Must** item is a blocker; do not guess.

## 1. Role Bootstrap
- Agent file: `agents/context-registrar.md` (solo: adopt it; orchestrator: it is the sub-agent).
- Skills: `speckit-git-commit` (only if the user asks) — read after the context below.

## 2. What to Load

| # | Context | Path / source | Priority | Read how |
|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 resume point, §6, §7 |
| C1 | Workflow rules | `../../update_feature_workflow.md` §0, §6, this phase | Must | sections |
| C2 | `verification.md`, `plan.md` | `<update-dir>/` | Must | full |
| C3 | Registries | §10 | Must | this feature's entries |
| C4 | Diff | `git diff --stat` | Should | summary |

## 3. What NOT to Load
- Source files, unless a record cannot be written without them.
- Anything already in context from an earlier phase: do not read it again.

## 4. How to Inject
- **Solo:** read the items, then keep a brief of at most 10 lines: goal, facts, constraints, open questions.
- **Orchestrator:** pass the Handoff Packet (§9), paths (with line ranges where possible) and the brief. Never paste whole files.

## 5. Readiness Check
- [ ] All **Must** items loaded and noted for the work item §5
- [ ] No contradiction between inputs (else blocker)
