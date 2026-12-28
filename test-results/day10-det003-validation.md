# DET-003 - Day 10 Synthetic Validation Report

Author: Aziz Ahmed Kamara

| Test ID | Scenario | Expected Detection | Result | Observation |
|---|---|---|---|---|
| TC-010-01 | Normal PowerShell Get-Date | false | Pass | False |
| TC-010-02 | Hidden window indicator | true | Pass | True |
| TC-010-03 | Encoded command indicator | true | Pass | True |
| TC-010-04 | Execution policy bypass indicator | true | Pass | True |
| TC-010-05 | Normal PowerShell Get-Service | false | Pass | False |
| TC-010-06 | Non-PowerShell executable | false | Pass | False |
| TC-010-07 | PowerShell 7 indicator | true | Pass | True |
| TC-010-08 | Mixed-case indicator | true | Pass | True |
| TC-010-09 | Multiple suspicious indicators | true | Pass | True |
| TC-010-10 | Empty command line | false | Pass | False |
| TC-010-11 | Outside lookback period | false | Pass | False |
| TC-010-12 | Incorrect event ID | false | Pass | False |

## Summary

- Tests designed: 12
- Tests passed: 12
- Tests failed: 0
- Pass rate: 100.0%
- Validation type: Synthetic process-level testing
- Live validation: Recorded separately
- Scheduled deployment: Pending

## Evidence

![Synthetic validation](../screenshots/day-10/08-day10-det003-synthetic-validation.png)
