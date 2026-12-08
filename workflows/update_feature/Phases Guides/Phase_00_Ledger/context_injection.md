# Context Injection — Phase 00 Ledger

> Load in this order. A missing **Must** item is a blocker; do not guess.

## 1. Role Bootstrap
- Agent file: `agents/context-registrar.md` (solo: adopt it; orchestrator: it is the sub-agent).
- Skills: — — read after the context below.

## 2. What to Load

| # | Context | Path / source | Priority | Read how |
|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | If resuming | §4 resume point, §6, §7 |
| C1 | Workflow rules | `../../update_feature_workflow.md` §0, §6, this phase | Must | sections |
| C2 | Ledger guide | `<claude>/templates/Work Ledger Template/work_ledger_guide.md` | Must | full |
| C3 | Ledger summary | `specs/work_ledger/summary.md` | Must | full |

## 3. What NOT to Load
- Any source code.
- Anything already in context from an earlier phase: do not read it again.

## 4. How to Inject
- **Solo:** read the items, then keep a brief of at most 10 lines: goal, facts, constraints, open questions.
- **Orchestrator:** pass the Handoff Packet (§9), paths (with line ranges where possible) and the brief. Never paste whole files.

## 5. Readiness Check
- [ ] All **Must** items loaded and noted for the work item §5
- [ ] No contradiction between inputs (else blocker)
