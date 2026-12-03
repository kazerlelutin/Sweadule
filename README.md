# Sweadule
Sweat + schedule. Autonomous, decentralized sports training system for clubs and independent publishers. One Rust application, embedded SQLite and local auth, one persistent volume; no mandatory external services. Human-readable SWEAT documents, encrypted portable ATHLETE identity, configurable fields, coaching workflows, offline PWA and federated exchange. Extensible via independent packages, SDK and agent-facing actions/resources/skills.
## Start (bootstrap only)
Development: docker compose -f compose.dev.yaml up --build
Tests: docker compose -f compose.dev.yaml run --rm app cargo test --workspace
Production smoke test: docker compose up -d --build
Native: cargo run -p sweadule. Health: /health. Current code is bootstrap, not a functional club application; build/CI/lockfile verification pending.
## Design and delivery
- [Roadmap](ROADMAP.md)
- [Governance](GOVERNANCE.md) and [business/license decisions](BUSINESS.md)
- [Architecture](docs/ARCHITECTURE.md), [logical model](docs/DATA-MODEL.md)
- [Product](docs/PRODUCT.md), [SWEAT](docs/SWEAT.md), [federation and ATHLETE](docs/FEDERATION.md)
- [Extensions and packages](docs/EXTENSIONS.md), [offline UI](docs/OFFLINE.md), [communication](docs/COMMUNICATION.md)
- [Agentic architecture](docs/AGENTIC.md), [testing](docs/TESTING.md), [deployment](docs/DEPLOYMENT.md)
- [Adoption](docs/MIGRATION.md), [agent instructions](AGENTS.md)
All planned acceptance requirements live in features/. No historical Valhalla migration: ARRD starts a new season. Quiz intended for independent publisher; no special SDK privileges. License choices approved, legal texts/notices still to install. Exact protocols/crypto/grammar/plugin ABI require ADRs. Paid services focus on expertise and bespoke work, never mandatory subscriptions to use software.

## Agent handoff
Start with [STATUS.md](STATUS.md), [task queue](TASKS/README.md), [proposed intermodule contracts](contracts/README.md) and [implementation skill](skills/implement-task/SKILL.md). First task SW-001.01; parallel work only after dependency gates.
