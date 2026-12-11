# Work Ledger — Agent Guide

> Read by every agent at the start of any task, with or without a workflow. Workflows reference this guide; they do not repeat it.

## Layout in a project
```
<project>/specs/work_ledger/
├── summary.md                      ← from summary_template.md
└── work_items/
    └── WI-0001-<slug>.md           ← from work_items/work_item_template.md
```
Missing folder → create it from these templates (orchestrator mode: the orchestrator creates it).

## Who writes
- **Orchestrator mode:** the orchestrator writes the work item and `summary.md`, in one batch at the end of each phase (a blocker or a user decision immediately). Other agents return proposed context and decisions in their replies. Proposed entries for shared registries (catalogs, feature context, memory) wait in the work item §8 until the Handoff phase, where `context-registrar` writes them.
- **Solo mode:** the single agent doing the task.

## Lifecycle

1. **Start of any task → check for unfinished work.** Read `summary.md`. If an item with status `Initiated`, `In Progress` or `Blocked` matches the task, ask the user whether to resume it; if yes, read its §4 *Resume point* and §6/§7 and continue from there. Do not open a second item for the same task.
2. **Create** (new task): next id from `summary.md` → create the work item from the template → status `Initiated` → add the catalog row and update last id + count. Record the workflow file name (or `—`).
3. **Start work** → status `In Progress`.
4. **During work — update at every one of these events:**
   - a phase / step starts or ends (§4 row, *Resume point*);
   - a reviewer verdict (§4);
   - a file is read as context (§5) or produced (§5 *Produced artifacts*);
   - an agent decides something without asking (§6.1);
   - the user answers, approves or rejects (§6.2);
   - a question or blocker is raised or resolved (§7, status `Blocked` ↔ `In Progress`).
5. **End** → `Completed` (done criteria met with evidence) or `Failed` (why, and what would be needed). Update the catalog row.

## Rules
1. Every status change updates the work item **and** its `summary.md` row in the same step.
2. Never invent entries; record only what happened. Assumptions are agent decisions (§6.1), marked as such.
3. Append-only history: correct by adding a new row that supersedes the old one.
4. Point to files by path; do not copy their content.
5. Never record secrets, credentials, or personal data.
