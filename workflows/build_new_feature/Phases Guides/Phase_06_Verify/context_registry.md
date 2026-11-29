# Context Registry — Phase 06 Verify

> Written by `context-registrar` from the entries the phase author proposes. Authors never write these files directly.

| # | Registry | Path | Action | Fields | Trigger |
|---|---|---|---|---|---|
| G1 | Verification report | `<feature-dir>/verification.md` | create | command outputs (format/analyze/test counts/coverage), scenario results with evidence, UI matrix (verified / not), pending device QA, failures | Phase exit |
| G2 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | §4 row + verdicts; §5 sources; §6.2 verification approval; §8 *Verification summary* | Phase exit |

## How to Write
- Evidence = command output excerpt, screenshot path, or runtime log — "looks fine" is not evidence.

## Verification
- [ ] `final-auditor` PASS; user approved
