# ADR 0001 — Embedded document-first monolith
Status: accepted direction; library selections provisional.
Context: small clubs need simple self-hosting and agent-friendly contracts.
Decision: Rust, embedded SQLite, local auth, one deployable application, readable SWEAT files, typed actions, optional plugins and repo-based living documentation. Separate personal data from portable content. Development and production containers are distinct. Avoid microservices and mandatory cloud dependencies.
Consequences: coordinate filesystem and DB snapshots, enforce capabilities centrally, design recoverable migrations. Exact parser grammar, plugin ABI, license and signing require separate decisions.
