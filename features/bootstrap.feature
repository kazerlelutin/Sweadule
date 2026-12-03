Feature: Acceptance runner bootstrap
  @implemented
  Scenario: Runner smoke test
    Given the bootstrap application is available
    When the health contract is evaluated
    Then the runner can assert the expected value
