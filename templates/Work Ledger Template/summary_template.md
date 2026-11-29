# Work Ledger — Summary

> **Location in a project:** `specs/work_ledger/summary.md`
> **Purpose:** Index of every agent task in this project. Read this first to find unfinished work and the next free id.
> **Writer:** `context-registrar` in orchestrator mode; the single agent in solo mode. Update it in the **same step** as any work-item create or status change, so the two never disagree.

| Field | Value |
|---|---|
| Last created work item id | `WI-0000` |
| Items count | `0` |
| Updated at | `YYYY-MM-DD HH:MM` |

**Rules**
1. Next id = last created id + 1, zero-padded to 4 digits (`WI-0001`). Ids are never reused, even for failed or deleted items.
2. Items count = number of rows in the catalog.
3. One row per work item; newest first. Status values: `Initiated` · `In Progress` · `Blocked` · `Failed` · `Completed`.

## Work Items Catalog

| ID | Task name | Workflow | Status | Current step | Created | Updated | File |
|---|---|---|---|---|---|---|---|
| `WI-0001` | [Task name] | [workflow file name or `—`] | Initiated | [phase / step] | YYYY-MM-DD | YYYY-MM-DD | `work_items/WI-0001-[slug].md` |
