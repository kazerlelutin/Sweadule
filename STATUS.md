# Delivery status
Baseline: PR #1 architecture/foundation. Product decisions documented; bootstrap HTTP endpoint and Cucumber runner exist. No business functionality verified. All roadmap items remain open.
## Next action
SW-001.01: verify bootstrap and establish reproducible build. One agent first; do not parallelize kernel implementation before interfaces are reviewed.
## Active work
No implementation agent assigned or running by this document. Claim tasks using a GitHub issue/PR with task ID and owner; check existing claims before starting. Only maintainer/coordinator resolves overlapping claims, merges and updates this file after verification.
## Gates
- SW-001.01: unverified build, missing Cargo.lock, CI and Docker verification pending.
- SW-002: proposed contracts need ADR/review before dependent implementation.
- SW-007: independent Quiz delivery not committed by publisher; integration fixtures cannot count as real delivery.
- Release: actual license texts/notices and dependency compatibility, crypto/protocol/grammar/plugin ADRs pending.
## Reporting template
Task ID | state (ready/claimed/blocked/review/done) | owner | branch/PR | dependency evidence | tests actually run and result | remaining issues.
No invented test results. A merged PR is not proof of acceptance unless its checks and behavior are verified. See TASKS/README.md.
