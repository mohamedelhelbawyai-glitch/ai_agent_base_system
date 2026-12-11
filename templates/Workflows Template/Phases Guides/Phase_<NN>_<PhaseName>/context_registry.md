# Context Registry — Phase <NN> <PhaseName>

> **Purpose:** Tell the agent **what** to record after this phase and **where/how**, so the knowledge survives as memory for later phases and future workflows.
> **Rule:** Write only facts produced or confirmed in this phase. Never record assumptions as facts — mark them `ASSUMPTION` or put them under Open Questions.

## 1. What to Register

| # | Registry | Path | Action (create / update / append) | Template | Fields to write | Trigger |
|---|---|---|---|---|---|---|
| G1 | <e.g. Feature context> | `<features/<feature>/feature_context.md>` | create | `templates/feature_context_template.md` | <sections> | Phase exit |
| G2 | <e.g. Feature catalog> | `<path>/feature_catalog.json` | update | `templates/feature_catalog_template.json` | `status`, `notes` | Phase exit |
| G3 | Work item | `<project>/specs/work_ledger/work_items/WI-####-<slug>.md` | update | `templates/Work Ledger Template/work_items/work_item_template.md` | §4 phase row, §5 context + artifacts, §6 decisions, §7 blockers, Resume point | Always |
| G4 | Ledger summary | `<project>/specs/work_ledger/summary.md` | update | `templates/Work Ledger Template/summary_template.md` | catalog row: status, current step, updated | Always |

## 2. How to Write
1. Read the registry file first; update the existing entry by its stable `id` — never duplicate or reuse ids.
2. Keep entries short and linkable (paths, ids) — the registry points to artifacts, it does not copy them.
3. Bump `updatedAt` / version fields where the template has them.
4. JSON registries must stay valid (parse after writing).
5. Write the work item and ledger summary in one batch at phase exit (orchestrator mode: the orchestrator writes them). Shared registries (catalogs, feature context, memory) are **proposed** here: store the entry in the work item §8 *Proposed registry entries*; it is written once, in the final Handoff phase. Sub-agents return proposed entries in their reply.

## 3. Verification
- [ ] Every row in §1 written or marked N/A with reason
- [ ] Files parse / render
- [ ] Ids and cross-links (`usedIn`, `dependencies`, `contextFilePath`) resolve
