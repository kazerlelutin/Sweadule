@planned @SW-002
Feature: Discoverable native capabilities
  Scenario: Discover extension skills
    Given an enabled extension exposing a skill and action
    When an authorized agent discovers capabilities
    Then the skill and action schema are available through a supported adapter
  Scenario: Agent instructions do not grant permission
    Given an agent without publication permission and a skill suggesting publication
    When the agent requests publication
    Then the dispatcher denies the action
  Scenario: Export sanitized development context
    Given an instance with personal athlete data
    When an administrator exports SDK development context
    Then contracts and configuration are included without personal records or secrets
