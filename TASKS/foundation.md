# Foundation — serial first
| ID | Depends on | Deliverable / acceptance |
|---|---|---|
| SW-001.01 | PR #1 available | Verify current Rust bootstrap; fix real compilation/format/clippy/Cucumber failures; generate and commit Cargo.lock; pin toolchain and use locked builds; verify dev/prod Docker and health smoke. Inspect existing CI before changing. |
| SW-001.02 | .01 | Workspace/module boundaries and configuration, persistent data directory, structured logs, CLI serve/health/config; restart test; no mandatory external network. |
| SW-001.03 | .02 | Embedded SQLite, WAL/FK/busy timeout, versioned migrations, storage transaction interface; fresh/restart and failure tests. |
| SW-001.04 | .03 | Local accounts, bootstrap admin, password hashing, sessions, CSRF, rate limits, recovery/revocation; no default credentials. |
| SW-001.05 | .04 | Embedded accessible UI shell, locale/timezone, identity defaults, progressive setup wizard and CLI equivalence; blank install offline. |
| SW-001.06 | .05 | End-to-end install/restart/auth tests on both containers, docs and verified CI; close SW-001 only with evidence. |
Starter pack application belongs to SW-006; leave explicit interface in wizard. Full release and updater belong to SW-003. Reference docs/DEPLOYMENT.md and features/onboarding.feature.
