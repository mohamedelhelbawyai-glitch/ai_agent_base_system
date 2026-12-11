# Context Registry — Phase 06 Verify

> Written by the orchestrator (solo: you) in one batch at phase exit. Rows whose action says **propose** are not written now: store the entry in the work item §8 *Proposed registry entries*; `context-registrar` writes it in Phase 07.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Verification report | `<feature-dir>/verification.md` | create: `qa-verifier` is read-only and returns the report; the orchestrator (solo: you) saves it unchanged | command outputs (format/analyze/test counts/coverage), scenario results with evidence, UI matrix (verified / not), pending device QA, failures | Phase exit |
| G2 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | §4 row + verdicts; §5 sources; §6.2 verification approval; §8 *Verification summary* | Phase exit |

## How to Write
- Evidence = command output excerpt, screenshot path, or runtime log — "looks fine" is not evidence.

## Verification
- [ ] `final-auditor` PASS; user approved
