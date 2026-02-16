# Agent Collaboration Interface

## Source of truth
- Product intent: `PRD.md` (must mirror latest PRD version)
- API contract: `contracts/openapi.yaml`
- Error/UX behavior: `contracts/error-codes.md`, `contracts/ui-states.md`
- Handoffs: `docs/handoffs/*.md`

## Working agreement
1. No direct frontend-backend dependency assumptions outside `contracts/*`.
2. Any API change starts with `contracts/openapi.yaml` update.
3. PRD conflict blocks implementation until PRD change is approved.
4. Every handoff must include `Blockers` and `Next actions`.

## Breaking change criteria
Treat as breaking if any of these is true:
- Removed endpoint/field
- Changed required/optional status
- Changed field type or enum values
- Changed error code semantics
- Changed auth/permission behavior

## Merge gate checklist
- [ ] PRD alignment confirmed
- [ ] Contract files updated when needed
- [ ] Error envelope fields preserved (`code`, `message`, `retryable`, `user_action`, `trace_id`)
- [ ] UI states handled for loading/empty/retryable/blocking
- [ ] Handoff document created or updated

## Ownership
- Frontend agent owns: `frontend/*`, UI state mapping
- Backend agent owns: `backend/*`, contract implementation
- Manager agent owns: PRD alignment, breaking change approval, release readiness
