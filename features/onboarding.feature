@planned @SW-001
Feature: Simple onboarding
  Scenario: Start without external services
    Given a new instance and no external network
    When an administrator completes the minimal setup
    Then a local account and instance identity are available
  Scenario: Apply a starter pack
    Given a verified compatible discipline pack
    When an administrator selects it during onboarding
    Then its roles, event types, fields and content are configured after preview
