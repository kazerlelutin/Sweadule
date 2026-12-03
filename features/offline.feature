@planned @SW-013
Feature: Offline training and reconciliation
  Scenario: Run prepared training without network
    Given an authorized coach has preloaded a session with exercises and images
    When the device loses network access
    Then instructions and series timer remain available
    And attendance and evaluation edits can be queued
  Scenario: Sync exactly once
    Given queued offline edits with stable action identifiers
    When network returns and a request is retried
    Then each permitted edit is applied at most once
  Scenario: Permission revoked while offline
    Given an offline edit from a coach whose permission was revoked
    When the edit is synchronized
    Then it is rejected and the conflict is visible
  Scenario: Capacity reservation cannot be confirmed offline
    Given a device without connectivity
    When an athlete requests the last event place
    Then the request is provisional until the server confirms it
