@planned @SW-002
Feature: Human-readable SWEAT documents
  Scenario: Multiple entities in one file
    Given a SWEAT document declaring two exercises in a namespace
    When the document is parsed
    Then each exercise has its own stable identity
  Scenario: Missing reference has a diagnostic
    Given a series referencing an unavailable exercise
    When the document is validated
    Then the missing reference is reported with its source location
  Scenario: Format round trip preserves meaning
    Given a valid document with media, references and durations
    When it is parsed, formatted and parsed again
    Then its semantic representation is unchanged
  Scenario: Invalid external edit preserves last valid view
    Given an indexed exercise document
    When an external editor writes invalid syntax
    Then the last valid indexed revision remains available
    And a diagnostic is visible
