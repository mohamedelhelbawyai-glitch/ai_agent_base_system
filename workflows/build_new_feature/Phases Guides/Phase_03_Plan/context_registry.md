# Context Registry — Phase 03 Plan

> Written by `context-registrar` from the entries the phase author proposes. Authors never write these files directly.

| # | Registry | Path | Action | Template | Fields | Trigger |
|---|---|---|---|---|---|---|
| G1 | Feature context | `<feature-dir>/feature_context.md` | create | `<claude>/templates/feature_context_template.md` | §0–§13 from spec + plan; §14 open questions | After user approves plan |
| G2 | Feature catalog | `specs/feature_catalog.json` | update | — | `status: in_progress`, `dependencies`, `notes` (key decisions, exceptions) | same |
| G3 | API catalog | `specs/api_catalog.json` | create/update (if API) | `<claude>/templates/api_catalog_template.json` | one entry per endpoint: `id`, `endpointName`, `goal`, `usedIn` (feature name exactly as in catalog), `dependencies`, `backendHandoffFilePath` | same |
| G4 | Work item | `specs/work_ledger/work_items/WI-####-<slug>.md` | update | §11 | §4 row + verdict; §5 sources; §6.1 structure/state decisions + constitution exceptions; §6.2 plan approval + approved dependencies/permissions | Phase exit |

## How to Write
1. Existing endpoint → append this feature to `usedIn`; never duplicate the endpoint.
2. `feature_context.md` points to spec/plan/contracts; do not copy them.
3. `context-registrar` writes; `feature-architect` proposes.

## Verification
- [ ] Both JSON files parse; ids resolve
- [ ] Phase 03 row = DONE with user approval
