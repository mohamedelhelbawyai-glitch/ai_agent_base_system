# Context Injection — Phase 01 Intake

> Load in order. A missing **Must** item → blocker, not a guess.

## 1. Role Bootstrap
- Author: `<claude>/agents/requirements-analyst.md` · Reviewer: `<claude>/agents/intake-auditor.md`
- Skill (optional): `brainstorming` — only to structure questions.

## 2. What to Load

| # | Context | Path / source | Priority | Read how | Why |
|---|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | Project Profile | `<project>/specs/project_profile.md` | Must | full | stack, rules, sources, commands. Expected fields: stack + versions · constitution path · rules / mistakes log · architecture, state, DI, network, storage, routing, l10n rules · design-system location · forbidden packages / patterns / skills · allowed skills · design source · contract source · spec folder naming · required docs · format / analyze / test / coverage / run commands · UI matrix · project memory location · Phase 05 expert agent |
| C2 | Workflow rules | `../../build_new_feature_workflow.md` §0, §3, §6, Phase 01 | Must | sections | guard-rails, input list |
| C3 | User inputs | I1–I9 as quoted by the orchestrator, design links, API handoff | Must | full | the request |
| C4 | Project agent entry | `<project>/CLAUDE.md`, `AGENTS.md` | Must (if exists) | full | project instructions |
| C5 | Registries | `<project>/specs/feature_catalog.json`, `specs/api_catalog.json` | Should | full | overlap / reuse |
| C6 | Prior specs | `<project>/specs/*/spec.md` titles + `data-model.md` of same-area features | Should | grep then sections | reuse, numbering |
| C7 | Project memory | location from C1 (e.g. `MEMORY.md`) | Should | index + matching entries | existing module owners |
| C8 | Shared code | shared state / models / handlers dirs named in C1 | Should | list + grep | reuse scan |

## 3. What NOT to Load
- Whole source tree; build / generated folders; other features' code beyond the reuse scan.

## 4. How to Inject
**Solo:** load C1–C8; write a 5–10 line Context Brief before Step 3.
**Orchestrator:** the orchestrator checks C1 exists, then sends `requirements-analyst` the Handoff Packet: C1, C4–C8 paths and the user's messages **quoted verbatim** (C3). It does not summarise or interpret the request. `intake-auditor` gets the intake summary, C1, C5 and the same verbatim messages.

## 5. Readiness Check
- [ ] Every loaded source reported for the work item §5
- [ ] Profile present (else blocker → user runs Project Discovery)
- [ ] User inputs captured verbatim
- [ ] No contradiction between inputs, or it is a blocker
