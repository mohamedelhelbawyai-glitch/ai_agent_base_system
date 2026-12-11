# [WI-0000] [Task name]

> **Location in a project:** `specs/work_ledger/work_items/WI-0000-[slug].md` (`slug` = kebab-case task name, ≤ 5 words)
> **Purpose:** The ledger entry for one agent task: what was asked, where it stands, what context was used, and every decision made. An agent that finds this item unfinished resumes from **§4 Progress → Resume point**.
> **Writer:** the orchestrator in orchestrator mode; the single agent in solo mode. Other agents propose entries in their replies. Never delete history: append, and mark superseded entries instead of editing them away.

## 1. Identity

| Field | Value |
|---|---|
| ID | `WI-0000` |
| Task name | [Short task name] |
| Workflow file | [`<claude>/workflows/<name>/<file>.md` + version — or `—` if no workflow was asked for] |
| Execution mode | [solo / orchestrator] |
| Requested by | user |
| Created | YYYY-MM-DD HH:MM |
| Last updated | YYYY-MM-DD HH:MM |
| Related | [spec folder, branch, other work item ids] |

## 2. Task Description

**Request (verbatim):**
> [The user's words, quoted exactly.]

**Restatement:** [2–3 sentences: what will be done and what done looks like.]

**Out of scope:** [What was explicitly excluded, or `—`.]

## 3. Status

**Current status:** `Initiated` <!-- Initiated | In Progress | Blocked | Failed | Completed -->

| When | From → To | Reason | By |
|---|---|---|---|
| YYYY-MM-DD HH:MM | — → Initiated | Work item created | [agent] |

> `Blocked` = waiting on the user or an external input (name it under §7). `Failed` = stopped and will not continue as is (say why and what would be needed). `Completed` = the workflow's DoD (or the task's done criteria) is met with evidence.

## 4. Progress

**Resume point:** [Phase / step to start from next, and what to read first — keep this current at every update.]

| # | Phase / step | Owner (agent) | Status | Reviewer verdict | Started | Finished | Outcome / evidence |
|---|---|---|---|---|---|---|---|
| 1 | [Phase 01 Intake / step name] | [agent] | TODO / IN PROGRESS / BLOCKED / DONE | [PASS / FAIL / —] | | | [path or note] |

## 5. Context Registry

Every file or source used as context for this task, so the work can be traced and resumed.

| # | Source (path / URL / tool) | Type (rule, spec, code, design, API, registry, user input…) | Used in phase / step | Why it was used | Read how (full / sections / grep) |
|---|---|---|---|---|---|
| C1 | | | | | |

**Produced artifacts** (files this task created or changed):

| Path | Created / changed | Phase / step |
|---|---|---|
| | | |

## 6. Decisions Registry

### 6.1 Agent decisions
Decisions an agent made without asking the user (defaults, choices between options, assumptions).

| # | When | Phase / step | Agent | Decision | Reason / alternatives rejected | Reversible? |
|---|---|---|---|---|---|---|
| A1 | | | | | | yes / no |

### 6.2 User decisions
Answers, approvals, rejections and choices made by the user.

| # | When | Phase / step | Question / checkpoint | User's decision (verbatim if short) | Effect |
|---|---|---|---|---|---|
| U1 | | | | | |

## 7. Open Questions & Blockers

| # | Item | Type (question / blocker) | Raised | Waiting on | Resolved (date, link to decision) |
|---|---|---|---|---|---|

## 8. Workflow Notes *(optional)*

Workflow-specific content the workflow file asks to keep here (e.g. intake summary, coverage matrix, verification summary). Use one sub-heading per item.

Keep a *Proposed registry entries* sub-heading for entries the phases propose for shared registries (feature catalog, API catalog, feature context, project memory). They are written in the Handoff phase, then marked `written` here.
