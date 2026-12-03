# SWEAT format — normative direction, draft syntax
Dedicated UTF-8 human-readable grammar, not Markdown/YAML front matter. Version marker, explicit entities, stable IDs independent of filename, namespace tied to publisher, one entity per file preferred but multiple allowed. No significant indentation or arbitrary executable expressions. Types EXERCISE, SERIES, SESSION, PROGRAM, SKILL, FRAMEWORK, ASSESSMENT, DISCIPLINE, QUIZ, RULES, future DIAGRAM; extensible types validated by registered schema. Durations support seconds/minutes, fixed/indicative/free. Explicit references across namespaces, pinned revisions for history, detect missing references, duplicate IDs and cycles. Relative assets constrained to package roots, licenses/provenance, media at entity or step. Parser, validator, formatter, HTML/text/JSON renderer, standalone Rust library/CLI; LSP/Tree-sitter later. Preserve unknown extensions or diagnose, never silently discard; source locations and round-trip tests. Exact grammar/escaping/termination and extension schema ADR before coding.
Draft example:
~~~text
!SWEAT 1
NAMESPACE strength
EXERCISE squat
TITLE: Squat
DURATION: 30s
[OBJECTIVES]
Strength
[STEPS]
- Controlled movement.
EXERCISE plank
TITLE: Plank
DURATION: 45s
~~~
~~~text
!SWEAT 1
SERIES warm-up
TITLE: Mixed circuit
[SEQUENCE]
REPEAT 4
  @strength:squat 30s
  REST 15s
  @explosivity:sprint 20s
  @strength:plank 45s
END
~~~
SESSION may reference series and exercises from several libraries. Standalone export includes licensed dependencies/media; referenced export retains source/version lock. Subscriptions, preview, fork and update through package manager. See EXTENSIONS.md. ATHLETE is separate encrypted archive (FEDERATION.md).
