@planned @SW-005
Feature: Reusable training content and progression
  Scenario: Compose cross-namespace series
    Given installed strength and explosivity exercise libraries
    When a coach creates a series using both with rests and repeated steps
    Then references resolve and known total duration is calculated
  Scenario: Reject recursive series
    Given a series that references itself transitively
    When the document is validated
    Then the dependency cycle is diagnosed
  Scenario: Media remains portable
    Given an exercise with licensed local image and video assets
    When it is exported as an autonomous package
    Then the relative media references resolve after import
  Scenario: Review a contribution
    Given an athlete proposes an exercise correction
    When an authorized coach approves it
    Then a new version is created with attribution
    And historical sessions retain the old version
  Scenario: Quick actual session report
    Given a planned session
    When a coach records only one cancelled exercise and one duration change
    Then other exercises retain their planned values in the actual report
    And the original plan remains unchanged
  Scenario: Adapt a cycle
    Given an active cycle with unmet skill objectives
    When a coach extends its duration and adjusts recommended exercises
    Then completed session history is unchanged
  Scenario: Self-assessment before coach score
    Given a skill with a configured blind self-assessment
    When an athlete submits a self-rating
    Then the coach score may be revealed
    And both evaluations remain distinct
  Scenario: Multi-session assessment campaign
    Given a campaign for several athletes and skills
    When a coach saves a partial grid and resumes at another session
    Then prior evaluations are preserved
  Scenario: Skill gates access to a slot
    Given a training visible only to athletes with a valid required certification
    When an athlete receives that certification
    Then the training becomes visible
    When the certification expires
    Then eligibility is rechecked and affected organizers are notified
