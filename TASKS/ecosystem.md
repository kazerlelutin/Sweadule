# Ecosystem and release
| ID | Depends on | Deliverable / acceptance |
|---|---|---|
| SW-006.01 | SW-002.01 | SDK manifest/capability ABI ADR; independent scoped external extension, lifecycle and test fixture. |
| SW-006.02 | SW-006.01, SW-002.04 | Source/signature/namespace/dependency resolver ADR, APT-style management, lock, subscribe/update/rollback/publish. |
| SW-006.03 | SW-006.01, SW-004.02 | UI kit/slots, isolation, identity/themes, layout customization, config export and starter pack install. |
| SW-006.04 | SW-006.02,.03, SW-002.05 | SDK CLI, sanitized context, dev logs, skills/examples and independently installed extension acceptance. |
| SW-012.01 | SW-002.01 | Protocol, trust, identity/archive cryptography ADRs; review before shared identity model implementation. |
| SW-012.02 | SW-012.01, SW-004.01 | ATHLETE encrypted export/import, declared vs attested claims, standalone profile. |
| SW-012.03 | SW-012.02, SW-004.04 | Peer discovery, consented field exchange, external registration/receipt, replay/SSRF/authorization and two-instance test. |
| SW-007.01 | SW-006.04 | Quiz public contract and QTI/GIFT interoperability acceptance; independent publisher delivery required, report blocker if absent. |
| SW-007.02 | SW-006.04, SW-005.03, SW-004.05 | Podium rewards/points/rankings/challenges/badges, correction/idempotency; quiz integration when available. |
| SW-008.01 | SW-006.04, SW-004.04 | Carpool seats, private locations, cost split and optional federated sharing. |
| SW-008.02 | SW-006.04, SW-014.02 | Rules, optional Discord, QR check-in; no external dependency for core. |
| SW-009.01 | agreed MVP workflows available | ARRD starter pack and new-season trial; no historical Valhalla migration. |
| SW-010.01 | all MVP tasks verified | Privacy/security/accessibility/restore and offline tests, embedded docs, legal notices, stable release. |
| SW-011 | post-MVP | Tactical editor, LSP, advanced Insights, optional agent runtime/marketplace and advanced ABI. |
Independent extensions may run in parallel after SDK stable. Federation contract design starts early; coordinate with SW-004.01. No production deployment or third-party publisher commitment implied.
