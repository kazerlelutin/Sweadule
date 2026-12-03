@planned @SW-014
Feature: Resilient communication
  Scenario: External notification failure
    Given a configured Discord connector that is unreachable
    When an organizer cancels a training
    Then cancellation is committed
    And internal notifications are available
    And failed external delivery is recorded for retry
