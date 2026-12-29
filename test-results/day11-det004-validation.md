# DET-004 - Day 11 Synthetic Validation Report

Author: Aziz Ahmed Kamara

| Test ID | Scenario | Expected Detection | Result | Observation |
|---|---|---|---|---|
| TC-011-01 | Administrators addition | true | Pass | Not recorded |
| TC-011-02 | Domain Admins addition | true | Pass | Not recorded |
| TC-011-03 | Enterprise Admins addition | true | Pass | Not recorded |
| TC-011-04 | Schema Admins addition | true | Pass | Not recorded |
| TC-011-05 | Built-in Users addition | false | Pass | Not recorded |
| TC-011-06 | Domain Users addition | false | Pass | Not recorded |
| TC-011-07 | Administrators removal | false | Pass | Not recorded |
| TC-011-08 | Missing group SID | false | Pass | Not recorded |
| TC-011-09 | Outside lookback | false | Pass | Not recorded |
| TC-011-10 | Exact lookback boundary | false | Pass | Not recorded |
| TC-011-11 | Renamed Administrators group | true | Pass | Not recorded |
| TC-011-12 | Invalid SID suffix | false | Pass | Not recorded |

## Summary

- Tests designed: 12
- Passed: 12
- Failed: 0
- Pending or blocked: 0
- Pass rate: 100.0%
- Validation scope: Synthetic detection logic
- Live privileged group addition: Not performed
- Scheduled deployment: Pending

## Evidence

![Synthetic validation](../screenshots/day-11/13-day11-det004-synthetic-validation.png)

![Test summary](../screenshots/day-11/14-day11-det004-synthetic-test-summary.png)
