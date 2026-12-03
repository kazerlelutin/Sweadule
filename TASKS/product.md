# Product and offline
| ID | Depends on | Deliverable / acceptance |
|---|---|---|
| SW-004.01 | SW-002.01 | Accounts/profile separation, delegation, custom role scopes, discipline/team/group/seasons and membership history. |
| SW-004.02 | SW-002.01 | Generic collection/schema/typed fields/relations, revision and migration preview. |
| SW-004.03 | SW-004.01,.02 | Event type/templates, dated recurrence, exceptions, stable occurrences, public projection contract. |
| SW-004.04 | SW-004.03 | Forms, category quotas/targets, waitlist/approval, availability rules, transactional RSVP and eligibility hook. |
| SW-004.05 | SW-004.04 | Attendance modes, bulk pointage/corrections, public HTML/text/JSON/ICS/feed access tests. |
| SW-005.01 | SW-002.04, SW-004.02 | Exercise library, media, contribution/revision/fork. |
| SW-005.02 | SW-005.01, SW-004.03 | Series/session composition, durations/repeats/timer, planned snapshot/actual and quick feedback. |
| SW-005.03 | SW-005.01, SW-004.01 | Skill graph, self/coach rating, campaigns, attestations and adaptive cycles. |
| SW-005.04 | SW-005.03, SW-004.04 | Eligibility visibility/registration checks, expiry/revocation/delegated overrides. |
| SW-013.01 | SW-002.01 | Offline action envelope ADR, scoped client storage and conflict policy; start early. |
| SW-013.02 | SW-013.01, SW-005.02, SW-004.05 | PWA prefetch, terrain timer, queue/sync and offline attendance/actual feedback. |
| SW-013.03 | SW-013.02, SW-005.03 | Offline evaluations, permission revocation/conflicts, personal dashboard; airplane mode E2E. |
| SW-014.01 | SW-002.02, SW-003.01 | Internal notifications/announcements/comments, preferences, durable delivery. |
| SW-014.02 | SW-014.01 | SMTP, PWA push and webhooks, retry diagnostics and external failure tests. |
Shared event/eligibility and offline contracts must be reviewed before parallel implementation; see docs/PRODUCT.md, OFFLINE.md, COMMUNICATION.md.
