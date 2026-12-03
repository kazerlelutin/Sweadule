# SWEAT format — draft
UTF-8 human-readable text, Markdown-compatible body with YAML front matter proposed. One extension .sweat; type and schema version in header. Stable IDs, optional locale, title, references, duration in integer minutes. No executable expressions. Unknown fields preserved or diagnosed; unknown required types rejected. References resolve within explicit pack namespaces, no arbitrary path traversal. Parser diagnostics include location. Round-trip preserves user text and unknown fields. Exact grammar to be validated through ADR and fixtures before stabilization.
Example:
~~~markdown
---
type: exercise
version: 1
id: lateral-block
duration_minutes: 10
---
# Lateral block
## Objectives
Maintain stable posture.
## Steps
1. Work in pairs.
~~~
Session documents may reference exercises via @exercise lateral-block (draft syntax). Packs include manifest, documents, media and license; no private data. Import previews conflicts; no silent overwrites. Export works without Sweadule.
