# Context Registry — Phase 02 Specify

> Written by `context-registrar` from the entries the phase author proposes. Authors never write these files directly.

| # | Registry | Path | Action | Template | Fields | Trigger |
|---|---|---|---|---|---|---|
| G1 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | workflow §11 | §1 *Related*: spec folder + branch; §4 row + verdict; §5 sources; §6.1 own design decisions; §6.2 clarify answers + spec approval; §7 open questions | Phase exit |
| G2 | Feature catalog | `<project>/specs/feature_catalog.json` | create file if missing; add entry | `<claude>/templates/feature_catalog_template.json` | `id` (next FEAT-###), `name`, `shortDescription`, `dependencies`, `status: planned`, `contextFilePath: specs/<NNN-name>/feature_context.md` | After user approves spec |

## How to Write
1. Never reuse an id; ids are stable.
2. Remove the template's `_instructions` and example entries when creating the file.
3. JSON must parse after writing (`python -m json.tool` or `jq .`).
4. `context-registrar` writes the catalog; `spec-author` proposes the entry.

## Verification
- [ ] Catalog parses; `contextFilePath` matches the feature folder
- [ ] Phase 02 row = DONE with user approval
