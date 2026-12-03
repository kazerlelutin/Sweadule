@planned @SW-012
Feature: Sovereign federation and portable identity
  Scenario: Local club works without any external service
    Given a private instance with local accounts
    When all remote services are unavailable
    Then local authentication and training remain available
  Scenario: External registration without a local account
    Given two independent instances and a public event form
    When an athlete approves sharing only the requested fields
    Then the organizer receives an external participant without creating an account
    And the home instance receives a registration receipt
  Scenario: Athlete changes club
    Given a profile with declared claims and signed historical attestations
    When its owner exports a password protected ATHLETE archive and imports it elsewhere
    Then the shareable history and provenance are preserved
    And the import grants no local permissions
  Scenario: Encrypted archive rejects incorrect password
    Given an encrypted ATHLETE archive
    When an importer supplies an incorrect password
    Then no personal data is disclosed or imported
  Scenario: Network membership grants no access to private data
    Given two instances in the same voluntary network
    When one requests the other's private roster without authorization
    Then access is denied
