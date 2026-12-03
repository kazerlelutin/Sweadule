@planned
Feature: Training management
  @SW-004
  Scenario: RSVP is distinct from attendance
    Given a member has accepted a training invitation
    When a coach records the member absent
    Then the RSVP remains accepted
    And actual attendance is absent
  @SW-005
  Scenario: Historical sessions preserve exercise versions
    Given a completed session referencing an exercise revision
    When the exercise template changes
    Then the completed session retains its original content
