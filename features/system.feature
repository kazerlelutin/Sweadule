@planned @SW-003
Feature: Portable and recoverable instance
  Scenario: Failed update restores matching version and data
    Given an instance with committed member and document data
    When an update fails its health check after migration
    Then the previous executable and matching data snapshot are restored
    And the failure is visible to the administrator
  Scenario: Export and restore an instance
    Given an instance with documents, media and plugin state
    When an administrator exports and imports it into a clean instance
    Then all supported data is restored
    And old sessions are invalidated
