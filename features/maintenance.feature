@planned @SW-003
Feature: Scheduled encrypted backup and recovery
  Scenario: Remote backup provider cannot read data
    Given a configured remote backup destination
    When a scheduled backup completes
    Then the archive is encrypted before upload
    And the destination does not receive the decryption key
  Scenario: Scheduled job recovers after restart
    Given a persistent scheduled job and an application restart
    When the scheduler resumes
    Then the job is recoverable without duplicate committed effects
  Scenario: Restore archive includes documents and extensions
    Given an encrypted complete instance backup
    When an administrator validates and restores it
    Then SQLite, files, media and plugin state match the backup
    And existing sessions are invalidated
