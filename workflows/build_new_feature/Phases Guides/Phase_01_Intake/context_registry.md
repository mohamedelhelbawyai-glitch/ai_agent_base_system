# Context Registry — Phase 01 Intake

> Written by the orchestrator (solo: you) in one batch at phase exit. Rows whose action says **propose** are not written now: store the entry in the work item §8 *Proposed registry entries*; `context-registrar` writes it in Phase 07. Record only facts found in files or said by the user.

## 1. What to Register

| # | Registry | Path | Action | Template | Fields | Trigger |
|---|---|---|---|---|---|---|
| G1 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | workflow §11 | §2 restatement, §4 Phase 01 row, §5 sources loaded, §6.2 user answers + per-spawn approvals, §6.1 analyst assumptions, §7 questions, §8 *Intake summary* (below), Exit Gate result | Phase exit |
| G2 | API handoff copy | `<feature-dir>/api_handoff.md` | create (if I4); the analyst writes it as a phase deliverable | `<claude>/templates/feature_based_api_handoff_template.md` | as provided — do not fill gaps | Phase exit |

### Intake summary (work item §8)
```md
## Intake
- Profile used: specs/project_profile.md (updated YYYY-MM-DD)
- I1 Story (verbatim):
- I2 Use cases (verbatim):
- I3 Backend need: · I4 Handoff:
- I6–I9 (value or "none — user"):
- Restatement:
- Reuse / overlaps: <paths>
- Classification: UI-only | business-logic | shared module · Touchpoints:
- Agent roster (plan, orchestrator mode): <list, date>
```

## 2. How to Write
1. User text is quoted, not paraphrased.
2. Reuse findings point to paths, not copies.

## 3. Verification
- [ ] Exit Gate result recorded with date (or `intake-auditor` PASS, if the user asked for it)
- [ ] Phase 01 row = DONE
