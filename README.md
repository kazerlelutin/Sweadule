# Sweadule

Sweat + schedule. Self-hosted, open-source sports club training management.

## Product principles
- One Rust application, embedded web UI, local authentication, SQLite on a persistent volume. No mandatory external service.
- Small clubs (target around 50 members), mobile-first and accessible.
- Human-readable portable .sweat documents; files authoritative for pedagogical content, SQLite authoritative for transactional/private data.
- Action-first architecture: UI, CLI, REST, MCP and plugins share typed actions, authorization, validation and audit.
- Public releases, optional paid hosting, support, extensions and content packs; no mandatory subscription to use the core.

## Initial architecture
Proposed stack: Axum, Tokio, SQLx with embedded SQLite, Serde, Clap, Askama/HTMX, embedded assets, Argon2id local auth, tracing. Evaluate Wasmtime for sandboxed external executable plugins; declarative plugins and compiled Rust modules first. All choices subject to POC. Keep domain boundaries explicit, not microservices.

Core: members, teams, roles, events/calendar, attendance, exercises, session plans, skills/progression, document parsing/validation, action/event registry, plugin lifecycle, backup/import/export/update. Revision-based bounded in-process caches, invalidate after committed writes, observe external content edits, isolate permission-sensitive results. No Redis.

## Extension contract
Versioned manifest, declared capabilities, namespaced actions/events/storage, optional UI contributions and document types, enable/disable, migration, backup/export and compatibility checks. Untrusted executable plugins have no direct database, filesystem or network access by default; remote plugins use scoped credentials. Enforce permissions at runtime, never only in agent instructions. Do not execute code from imported archives without explicit approval.

Initial extensions:
- Quiz: author/import questions, explanations, categories, attempts, scores, progression; .sweat documents.
- Podium: configurable leaderboards, periods, badges and Hall of Fame; consume events such as quiz.completed, with opt-in visibility and fair ranking rules.
- Carpool: attach trips to events, drivers, departure time/place, seats, reservations/cancellation, privacy of pickup locations, transactional capacity enforcement.
- Discord: optional account linking/authentication, role mapping and notifications; local admin remains usable.
- Rules: versioned sporting regulations, searchable and referenced by questions/exercises.
- Weather and MidgARRD compatibility as optional follow-ups.

## Self-hosting and system maintenance
Reference: https://github.com/kazerlelutin/twsb/blob/main/src/server/update.server.ts
and https://github.com/kazerlelutin/twsb/blob/main/src/server/export.server.ts
and https://github.com/kazerlelutin/twsb/blob/main/.github/workflows/release.yml

Public GitHub releases, native binaries (initial Linux amd64/arm64 proposed), GHCR images, optional CapRover artifact. Admin system screen: installed/latest version, release notes, check now, update progress, manual/automatic backup, restore, import/export and diagnostics. Cache release checks (six hours suggested). Launcher/supervisor via same Rust executable, versioned binaries and durable pending state. Stage downloads, verify checksums and signed manifest, reject unsafe archives, stop writes, snapshot SQLite plus documents/media/plugin data, activate candidate, migrate and health-check before commit; restore previous version and matching snapshot on failure. Keep backups after failures. No Docker socket required; document image-managed versus in-app update modes. Offline use and manual installation supported.

Full instance archive: versioned manifest, consistent SQLite snapshot, content, media, plugin state/config; private archive with restricted access, secrets handled explicitly, sessions revoked on import. Separate portable content packs without personal data. Validate and stage imports, show preview, create rollback backup, reject incompatible versions or unsafe paths. Test restart and failed migration recovery.

## Valhalla replacement
Source: https://github.com/ARRD-roller-derby/valhalla
Existing README describes Discord auth/roles/notifications, events, progression and learning games. Tree includes members, addresses, events, badges/Hall of Fame, questions/rules, weather, MidgARRD carpool APIs. Audit actual models and routes before implementing migration. Build local migration tooling from authorized MongoDB export; map identifiers, users, attendance, quiz, badges, carpool and media where available; dry run, report missing/conflicting data, preserve source untouched, avoid copying tokens/sessions, verify parity before switching ARRD. Do not make club-specific behavior mandatory.

## Delivery sequence
1. Rust workspace, embedded UI, local auth, SQLite, data volume, CLI, CI and release packaging.
2. Versioned action/event registry, cache invalidation, document parser and schema, import/export and backup/update POC.
3. Members, events, attendance, exercises, sessions and progression.
4. Plugin SDK and first vertical slice Quiz -> Podium; then Carpool, Discord, Rules.
5. Valhalla migration rehearsal and production parity.
6. Optional marketplace/hosting/support.

## Agentic development
Add AGENTS.md, architecture decisions, module contracts, schemas, fixtures and acceptance tests. Each feature defines permissions, events, actions, cache dependencies, migration, documentation, tests. Use cargo fmt, clippy, unit/integration tests and browser accessibility/E2E checks. Agents use scoped tokens; draft/preview before publication or destructive changes. No AI required for normal use.

Status: initial design, not implemented. License, exact SWEAT grammar, plugin ABI and distribution signing strategy to be finalized before public release.

## Repository guide
- [Roadmap](ROADMAP.md)
- [Architecture](docs/ARCHITECTURE.md)
- [Deployment](docs/DEPLOYMENT.md)
- [SWEAT format](docs/SWEAT.md)
- [Testing and living documentation](docs/TESTING.md)
- [Valhalla migration](docs/MIGRATION.md)
- [Agent instructions](AGENTS.md)

Bootstrap only: cargo run -p sweadule or docker compose -f compose.dev.yaml up --build for development; docker compose up -d --build for production-style smoke testing. Health endpoint /health. No database or business functionality implemented yet. Planned Gherkin scenarios are not passing tests. Cargo.lock and dependency pinning remain to be established after first verified build.
