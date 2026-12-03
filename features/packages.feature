@planned @SW-006
Feature: Independent packages and extension capabilities
  Scenario: Remove a package source
    Given an installed package from an independent club source
    When the administrator removes that source
    Then installed functionality remains usable
  Scenario: Update requires additional permissions
    Given an installed extension with limited grants
    When an update requests a new permission
    Then the update cannot acquire the permission silently
  Scenario: Publish selected packages without a central registry
    Given two instances and an opted-in package source
    When the second adds that source and installs a signed compatible package
    Then no official catalogue is required
  Scenario: Namespace collision
    Given a trusted package with a locked publisher identity
    When a different publisher offers the same namespace
    Then the conflict is reported and no silent replacement occurs
  Scenario: Export a configuration as a package
    Given a club with customized events, fields and exercises
    When the administrator exports selected configuration
    Then the package can be installed on another instance without personal data
  Scenario: Independent extension uses public SDK
    Given an independently installed extension with scoped capabilities
    When it requests an allowed action and an unauthorized action
    Then only the allowed action succeeds
  Scenario: Theme and widget customization
    Given an installed widget and a club identity theme
    When an administrator arranges the widget and an athlete customizes their dashboard
    Then the widget respects the theme and athlete permissions
