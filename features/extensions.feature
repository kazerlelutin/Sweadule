@planned
Feature: Optional extensions
  @SW-007
  Scenario: Quiz completion contributes to podium
    Given Quiz and Podium are enabled with a configured ranking
    When a qualifying quiz attempt completes
    Then Podium consumes the completion once
  @SW-008
  Scenario: Last carpool seat cannot be booked twice
    Given an event carpool with one available seat
    When two members concurrently request that seat
    Then exactly one reservation succeeds
  @SW-006
  Scenario: Plugin cannot exceed granted permissions
    Given a plugin without permission to read member records
    When it requests member records
    Then access is denied
