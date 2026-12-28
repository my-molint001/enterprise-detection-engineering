# DET-002 - Day 09 Validation Report

Author: Aziz Ahmed Kamara

| Test ID | Scenario | Expected Detection | Result | Actual Observation |
|---|---|---|---|---|
| TC-009-01 | Six distinct accounts | true | Pass | Observed |
| TC-009-02 | Two distinct accounts | false | Pass | Observed|
| TC-009-03 | Ten failures against one account | false | Pass | Observed |
| TC-009-04 | Below threshold — four accounts | false | Pass | Observed |
| TC-009-05 | At threshold — five accounts | true | Pass | Observed |
| TC-009-06 | Successful logons only | false | Pass | Observed |
| TC-009-07 | Missing source IP | false | Pass | Observed |
| TC-009-08 | Loopback source IP | false | Pass | Observed |
| TC-009-09 | Outside lookback window | false | Pass | Observed |
| TC-009-10 | Accounts split across source IPs | false | Pass | Observed |
| TC-009-11 | Mixed successful and failed logons | true | Pass | Observed |
| TC-009-12 | Missing target usernames | false | Pass | Observed |

## Validation Summary

- Tests designed: 12
- Passed: 12
- Failed: 0
- Pass rate: 100.0%
- Validation type: Synthetic event-level testing
- Scheduled analytics deployment: Pending

## Evidence

![DET-002 Validation](../screenshots/day-09/07-day09-det002-synthetic-validation.png)
