# Target architecture
One club per instance, approximately 50 members. Rust monolith with embedded UI, local auth, SQLite, CLI and optional MCP. No mandatory external service. Proposed stack: Axum, Tokio, SQLx bundled SQLite, Serde, Clap, Askama/HTMX, embedded assets, Argon2id, tracing. Separate domain, application actions, infrastructure, adapters, documents and plugin contracts; split crates only at useful boundaries. Domain never depends on HTTP or SQL.
## Actions and events
Stable namespaced action IDs, typed schemas, actor/scope, permission, validation, errors, audit, idempotency and cache dependencies. All adapters use the same dispatcher. Publish events after commit through durable outbox; consumers idempotent. MCP exposes authorized actions only. Draft/preview before destructive actions.
## Data
SQLite is authoritative for accounts, members, teams, events, attendance, evaluations and private plugin state. Documents are authoritative for reusable exercises, session templates, programs, rules and quizzes; index rebuildable. Stable IDs and revisions; scheduled sessions preserve historical snapshots. WAL, foreign keys, busy timeout, migrations. Atomic file writes, recoverable journal and reconciliation. External changes invalidate index; invalid edits preserve last valid view and show diagnostics.
## Cache
Bounded in-process cache keyed by query, scope and domain revisions. Invalidate after commit under synchronization, including dependent projections. No SQL for valid cached query (authorization checked separately); permissions revocation invalidates relevant caches. Rebuild on restart. External fetches may use TTL. Metrics without personal data.
## Security
Local bootstrap admin, Argon2id, secure session cookies, CSRF, rate limits, scoped roles and tokens, session revocation. No open registration by default. Separate account from member. Discord optional; local recovery remains possible. No secrets in logs or exported content packs.
## Extensions
Manifest with ID, version, API compatibility, permissions, actions, events, storage, UI contributions and document types. Compiled trusted Rust modules and declarative plugins first; sandboxed WASM and external scoped API/MCP adapters later. Namespaced storage; no direct SQL, network or filesystem by default for untrusted code. Explicit install/enable/disable, migration, backup and export contracts; no implicit execution from archives.
## Distribution
Public GitHub releases, native binaries and GHCR images. Stable supervisor runs versioned server binary, no Docker socket. Stage and verify signed manifests/checksums; quiesce writes, snapshot DB/files/plugin state, migrate candidate, health check, commit or rollback both data and executable. Retain recovery backups. Offline operation and manual update. Distinguish image-managed and in-app release modes. See DEPLOYMENT.md.
## UI
Mobile-first, accessible, keyboard navigable, French/English initially proposed. Admin system screen for version, notes, backup, rollback, import/export, plugins and cache diagnostics. User-facing help and developer documentation versioned in repo; embed a generated static documentation bundle later.
