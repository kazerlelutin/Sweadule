@planned @SW-004
Feature: Configurable events, quotas and availability
  Scenario: Relational custom field
    Given a locations collection and a relation field on a match type
    When an organizer selects a saved venue
    Then the event references that venue
  Scenario: Change a recurring slot from an effective date
    Given a permanent Wednesday training series
    When an organizer changes its location from February 1
    Then earlier occurrences retain their location
    And later occurrences use the new location
  Scenario: Holiday exception cancels selected occurrences
    Given recurring events and a holiday interval
    When an organizer applies the holiday exception
    Then affected occurrences are marked cancelled without deleting history
  Scenario: End a recurring slot
    Given a recurring slot with no end date
    When an organizer ends it at a specified date
    Then no new occurrences are generated after that date
  Scenario: Hard minimum does not prevent recruitment
    Given an event with an unmet mandatory minimum
    When the organizer publishes it for registration
    Then recruitment remains available
    And final validation is blocked until the minimum is met
  Scenario: Last available category place
    Given a category with one remaining place and waiting list enabled
    When two eligible athletes register concurrently
    Then at most one is confirmed
    And the other is waitlisted
  Scenario: Target is informational
    Given an event whose target is exceeded without exceeding a hard maximum
    When another eligible participant registers
    Then the target does not block registration
  Scenario: Public formats use identical disclosure rules
    Given a public event with private participants and visible participant count
    When an anonymous visitor requests HTML, text, JSON or calendar output
    Then no private participant identity appears
    And the permitted count is visible
  Scenario: Availability precedence and approval
    Given an athlete normally available Wednesday but on holiday this week
    When the athlete explicitly declares availability for a Wednesday event requiring approval
    Then the explicit availability overrides the holiday
    And registration is not confirmed without approval
  Scenario: Post-event bulk pointage
    Given a training with registered athletes and one unregistered attendee
    When a coach confirms attendance and records exceptions
    Then actual presence is stored separately from registration
    And the unregistered attendee can be recorded
