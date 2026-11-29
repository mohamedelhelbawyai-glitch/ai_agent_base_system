# Context Injection — Phase 02 Specify

## 1. Role Bootstrap
- Author: `<claude>/agents/spec-author.md` · Reviewer: `<claude>/agents/spec-reviewer.md`
- Skills (load after context): `speckit-git-feature`, `speckit-specify`, `speckit-clarify`, `speckit-checklist`

## 2. What to Load

| # | Context | Path | Priority | Read how | Why |
|---|---|---|---|---|---|
| C0 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | Workflow rules | `../../build_new_feature_workflow.md` §0, §6, Phase 02 | Must | sections | gate |
| C2 | Profile + work item | `<project>/specs/project_profile.md`, work item §2, §6, §8 (intake) | Must | full | rules + inputs |
| C3 | Constitution | path from Profile | Must | full | constraints on scope (e.g. guest-first, offline) |
| C4 | Spec template | `<project>/.specify/templates/spec-template.md` | Must | full | structure |
| C5 | Design reference | from Profile / I7 | Must (if given) | full | source of truth for UI |
| C6 | Contract source | `<feature-dir>/api_handoff.md` or Profile | Must (if backend) | full | conflict check |
| C7 | Sibling spec | best matching `specs/*/spec.md` (e.g. Sakinah `017-bookmarks`) | Should | full | style reference |
| C8 | Feature catalog | `specs/feature_catalog.json` | Should | filtered on dependencies | dependencies |

## 3. What NOT to Load
- Source code (spec is what/why); plan files of other features.

## 4. How to Inject
**Solo:** load C1–C8, write the Context Brief (stories, own-decision areas, known conflicts) in your notes.
**Orchestrator:** Packet with C2–C6 paths + Brief: approved intake facts, items the user said "none" to, what to ignore. Reviewer gets C1–C3, C6 + `spec.md` path — never the author's reasoning.

## 5. Readiness Check
- [ ] Every loaded source reported for the work item §5
- [ ] Next free spec number confirmed
- [ ] Design / contract loaded or confirmed absent
