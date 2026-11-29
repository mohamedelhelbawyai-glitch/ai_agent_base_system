# Context Registry — Phase 01 Intake

> Written by `context-registrar` from the analyst's proposed entries. Record only facts found in files or said by the user.

## 1. What to Register

| # | Registry | Path | Action | Template | Fields | Trigger |
|---|---|---|---|---|---|---|
| G1 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | workflow §11 | §2 restatement, §4 Phase 01 row, §5 sources loaded, §6.2 user answers + roster approval, §6.1 analyst assumptions, §7 questions, §8 *Intake summary* (below), auditor verdict | Phase exit |
| G2 | API handoff copy | `<feature-dir>/api_handoff.md` | create (if I4) | `<claude>/templates/feature_based_api_handoff_template.md` | as provided — do not fill gaps | Phase exit |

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
- Approved agent roster: <list, date>
```

## 2. How to Write
1. User text is quoted, not paraphrased.
2. Reuse findings point to paths, not copies.

## 3. Verification
- [ ] `intake-auditor` PASS recorded with date
- [ ] Phase 01 row = DONE
