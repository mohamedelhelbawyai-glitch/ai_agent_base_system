# Context Injection — Phase 00 Ledger

## 1. Role Bootstrap
- Role: `<claude>/agents/context-registrar.md` (solo: you).

## 2. What to Load

| # | Context | Path | Priority | Read how | Why |
|---|---|---|---|---|---|
| C1 | Ledger guide | `<claude>/templates/Work Ledger Template/work_ledger_guide.md` | Must | full | lifecycle + rules |
| C2 | Ledger summary | `<project>/specs/work_ledger/summary.md` | Must (if exists) | full | unfinished items, next id |
| C3 | Matching work item | `<project>/specs/work_ledger/work_items/WI-####-<slug>.md` | Must (if resuming) | full | resume point, decisions |
| C4 | Templates | `<claude>/templates/Work Ledger Template/summary_template.md`, `work_items/work_item_template.md` | Must (if creating) | full | structure |
| C5 | User request | as quoted by the orchestrator | Must | full | §2 verbatim + matching |

## 3. How to Inject
**Orchestrator:** Packet with C1–C5 and the user's request verbatim. The registrar returns either "resume candidate WI-#### (status, resume point)" — the orchestrator asks the user — or "created WI-####".
