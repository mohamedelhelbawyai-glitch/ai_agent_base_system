# Context Injection — Phase 06 Verify

## 1. Role Bootstrap
- Verifier: `<claude>/agents/qa-verifier.md` · Auditor: `<claude>/agents/final-auditor.md` (different reader — in solo mode, do the audit only after re-reading `verification.md` from disk).
- Skills: `mobile_testing_suite`, coverage skill for the stack, `code-review` (optional).

## 2. What to Load

| # | Context | Path | Priority | Read how | Why |
|---|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | DoD | `../../build_new_feature_workflow.md` §5 + Phase 06 | Must | sections | what to prove |
| C2 | Spec scenarios | `spec.md` | Must | full | acceptance |
| C3 | Quickstart | `quickstart.md` | Must | full | manual steps |
| C4 | Profile commands + UI matrix | `<project>/specs/project_profile.md` | Must | commands + UI matrix | how to check |
| C5 | Tasks + recorded deviations | `tasks.md`, work item §6 | Should | full | what changed |
| C6 | Registries | `feature_context.md`, catalogs | Should (auditor: Must) | full | docs current |

## 3. What NOT to Load
- Implementation reasoning from Phase 05 — verify behaviour, not intent.

## 4. How to Inject
**Orchestrator:** Packet to `qa-verifier` with C1–C5; then Packet to `final-auditor` with C1, C2, C6 + `verification.md` (not the verifier's chat).

## 5. Readiness Check
- [ ] Every loaded source reported for the work item §5
- [ ] App/simulator availability known (else plan "pending device QA")
