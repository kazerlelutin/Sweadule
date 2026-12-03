@planned @SW-008
Feature: Event transport
  Scenario: Indicative cost split
    Given a trip with fuel and toll costs and an organizer-selected split rule
    When the organizer requests a cost estimate
    Then each share is calculated without processing payments
  Scenario: Hide private pickup addresses
    Given a trip with a private pickup address
    When an unauthorized member views transport availability
    Then the private address is not disclosed
