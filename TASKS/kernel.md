# Kernel and maintenance
| ID | Depends on | Deliverable / acceptance |
|---|---|---|
| SW-002.01 | SW-001.06 | Review ADR and typed action/actor/scope/error contracts, dispatcher and policy tests across adapters. |
| SW-002.02 | SW-002.01 | Durable outbox/idempotency and synchronized revision cache; rollback, replay, permissions tests. |
| SW-002.03 | SW-002.01 | SWEAT grammar ADR, fixtures, parser/validator/formatter and references; standalone crate; source diagnostics. |
| SW-002.04 | SW-002.03, .02 | Document store/index, atomic writes/recovery/watch, media constraints, historical revisions. |
| SW-002.05 | SW-002.01 | Capability discovery, CLI/API/MCP adapter, skills/resources export and scoped tokens; verify Skills over MCP compatibility, no runtime dependency. |
| SW-003.01 | SW-002.02 | Persistent scheduler, retries, timeout, concurrency, diagnostics. |
| SW-003.02 | SW-002.04, SW-003.01 | Archive/crypto ADR; coherent encrypted backup/import/export, remote adapter and restore failure tests. |
| SW-003.03 | SW-003.02 | Signed release manifest ADR, locked native/GHCR/CapRover pipeline, supervisor/rollback and admin system UI. |
Parallel candidates after SW-002.01 review: .02, .03, .05 with disjoint files and coordinator-owned integration. Maintenance requires document persistence before full snapshot.
