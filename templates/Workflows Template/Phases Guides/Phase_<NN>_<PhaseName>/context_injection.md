# Context Injection — Phase <NN> <PhaseName>

> **Purpose:** Tell the agent **what** context to load before this phase and **how** to inject it, so it starts with the facts it needs and nothing that pulls it off-task.
> **Rule:** Load items in the order listed. If a **Must** item is missing, stop and raise a blocker — do not substitute guesses.

## 1. Role Bootstrap
- Load agent file: `agents/<agent-name>.md` (solo mode: adopt it as your instructions; orchestrator mode: it is the sub-agent definition).
- Load skills: `skills/<skill-name>/SKILL.md` — read **after** the context below is loaded, not before.

## 2. What to Load

| # | Context | Path / source | Priority (Must / Should / If relevant) | Read how (full / sections / grep) | Why it is needed |
|---|---|---|---|---|---|
| C0 | Work item | `<project>/specs/work_ledger/work_items/WI-####-<slug>.md` | Must | §4 Resume point, §6, §7 | where the run stands, decisions already made |
| C1 | Workflow rules | `../../workflow_template.md` §0, §6 | Must | sections | guard-rails |
| C2 | Project rules | `rules/<file>.md` | Must | full | conventions |
| C3 | Previous phase outcome | <path> | Must | full | input |
| C4 | Registry lookup | <e.g. feature catalog: entries this feature depends on> | Should | filtered | avoid duplication |
| C5 | <...> | | | | |

## 3. What NOT to Load
- <e.g. Unrelated features' context files; full source tree; previous runs' drafts>

## 4. How to Inject

**Solo mode** — read the items above into your working context; before Step 2 of the phase, write a 5–10 line *Context Brief* at the top of the phase's working notes: goal, key facts, constraints, open questions.

**Orchestrator mode** — do **not** paste whole files into the sub-agent prompt. Pass:
1. The Handoff Packet (workflow §9).
2. The paths from §2 marked **Must**, plus this file's path, so the sub-agent loads them itself.
3. A Context Brief (≤10 lines) written by the orchestrator: decisions already made, constraints, what to ignore.

## 5. Readiness Check (before Step 2)
- [ ] All **Must** items loaded and listed in the work item §5
- [ ] Context Brief written
- [ ] No contradiction between inputs (else → blocker)
