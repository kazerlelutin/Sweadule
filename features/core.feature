@planned @SW-002
Feature: Shared actions and revision cache
  Scenario: Unauthorized action is rejected on every adapter
    Given a member without permission to edit exercises
    When the member requests an exercise edit
    Then the action is forbidden without changing data
  Scenario: Cache serves unchanged data
    Given an authorized cached member query
    When the same query is repeated without changes
    Then the query performs no database read
  Scenario: Committed update invalidates cache
    Given a cached member query
    When an authorized member update commits
    Then the next query returns the updated data
