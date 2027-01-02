# DET-005 - Day 15 Synthetic Validation Report

Author: Aziz Ahmed Kamara

| Test ID | Scenario | Expected Detection | Actual Detection | Result |
|---|---|---|---|---|
| TC-015-01 | Five failures followed by success | Yes | Yes | PASS |
| TC-015-02 | Four failures followed by success | No | No | PASS |
| TC-015-03 | Eight failures followed by success | Yes | Yes | PASS |
| TC-015-04 | Outside correlation window | No | No | PASS |
| TC-015-05 | Different account | No | No | PASS |
| TC-015-06 | No failed logons | No | No | PASS |
| TC-015-07 | Different computer | No | No | PASS |
| TC-015-08 | Exactly 15-minute boundary | Yes | Yes | PASS |
| TC-015-09 | Failure after success | No | No | PASS |
| TC-015-10 | No successful logon | No | No | PASS |
| TC-015-11 | Different capitalization | Yes | Yes | PASS |
| TC-015-12 | Different domain | No | No | PASS |

## Summary

- Planned tests: 12
- Passed: 12
- Failed: 0
- Pending: 0
- Planned test pass rate: 100.0%

Synthetic validation does not establish scheduled alert generation.
