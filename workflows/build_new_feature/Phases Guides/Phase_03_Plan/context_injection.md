# Context Injection — Phase 03 Plan

## 1. Role Bootstrap
- Author: `<claude>/agents/feature-architect.md` · Reviewer: `<claude>/agents/plan-reviewer.md`
- Skills: `speckit-plan`; stack skills listed as allowed in the Profile (Flutter: `flutter-state-management-selector`; `flutter-clean-architecture` advisory only); `design-api-review` if consuming an API.

## 2. What to Load

| # | Context | Path | Priority | Read how | Why |
|---|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | Workflow rules | `../../build_new_feature_workflow.md` §0, §6, Phase 03 | Must | sections | plan must-haves |
| C2 | Approved spec | `<feature-dir>/spec.md` | Must | full | requirements |
| C3 | Profile + work item | `<project>/specs/project_profile.md`, work item §6, §8 (reuse findings, decisions) | Must | full | stack, rules, reuse |
| C4 | Constitution + mistakes log | Profile paths | Must | full | Constitution Check |
| C5 | Plan template | `.specify/templates/plan-template.md` | Must | full | structure |
| C6 | Contract source | `api_handoff.md` / `specs/api_catalog.json` | Must (if backend) | full / filtered | models |
| C7 | Sibling plan set | best match `specs/*/{plan,data-model}.md`, `contracts/` | Should | full | pattern to mirror |
| C8 | Shared code to reuse | paths from reuse findings | Should | read the files | avoid duplicates |
| C9 | Design tokens / l10n / routes / keys | dirs from Profile | Should | list + grep | new-token table |

## 3. What NOT to Load
- Unrelated features' code; generic rules the constitution overrides (load only to know what to ignore).

## 4. How to Inject
**Solo:** Brief: classification, reuse targets, state decision candidates, open questions.
**Orchestrator:** Packet with C2–C8 paths + Brief listing "decisions already made by the user" (copied from the work item §6). Reviewer gets C1, C2, C4, C6 + plan files.

## 5. Readiness Check
- [ ] Every loaded source reported for the work item §5
- [ ] Every reuse target opened, not just listed
