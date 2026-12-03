@planned @SW-007
Feature: Independent quiz and rewards
  Scenario: Award skill and attendance independently
    Given distinct configured skill and attendance rewards
    When qualifying skill validation and attendance events are committed
    Then each reward is granted according to its rule
  Scenario: Correct a duplicate or revoked achievement
    Given a previously rewarded achievement
    When its event is replayed or its validity is revoked
    Then no duplicate reward is created
    And revocation follows the configured correction rule
  Scenario: Import external question format
    Given a supported QTI or GIFT question package
    When the Quiz extension imports it
    Then supported question semantics are preserved
    And unsupported conversion details are reported
