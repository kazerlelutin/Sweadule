# Agent task queue
ROADMAP.md is product scope; this queue decomposes it into reviewable work. IDs are stable. Default state planned; only SW-001.01 is ready at baseline, subject to current branch/CI inspection. Read STATUS.md, AGENTS.md, relevant docs and features. Dependencies mean merged and verified, not merely started. Worktree/branch per task, claim by issue or draft PR; avoid duplicate work. Shared files (Cargo workspace/lock, migrations, contracts, global routing, CI) have one integration owner per wave. Agents propose changes in dedicated PRs, never merge or deploy without authorization. Rebase against accepted base; stop on incompatible interface decisions, report blocker, propose ADR. Parallel agents may work on disjoint ownership after dependencies pass; coordinator integrates in dependency order. Update task evidence in PR, coordinator updates STATUS.md to avoid conflicts.
## Queue files
- foundation.md: SW-001
- kernel.md: SW-002/003
- product.md: SW-004/005/013/014
- ecosystem.md: SW-006/007/008/012/009/010/011
## Per-task definition of done
Implementation plus relevant Gherkin steps (promote only covered scenarios), unit/integration tests, docs, permissions, cache/offline implications, migrations if needed, actual commands/results, no secrets. A task may introduce additional scenarios; existing scenarios are not exhaustive. Do not equate scaffold or mock smoke tests with actual domain coverage.
