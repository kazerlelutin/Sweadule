@planned @SW-004
Feature: Accounts, roles and configurable membership
  Scenario: Parent manages two athlete profiles
    Given an account with explicit delegation for two profiles
    When the account registers one athlete for an event
    Then the registration belongs only to that athlete
  Scenario: Team-scoped permission
    Given a custom role allowing evaluation only in team A
    When its holder attempts to evaluate a member of team B
    Then the action is denied
  Scenario: Season renewal preserves past assignments
    Given a membership and team assignment from a previous season
    When a new season changes the team assignment
    Then the historical assignment remains available
  Scenario: Role names carry no intrinsic permissions
    Given a role named Administrator without system permissions
    When its holder requests a system backup
    Then the action is denied
