# DET-001 Day 08 Validation Report

| Test ID | Scenario | Result | Notes |
|---|---|---|---|
| TC-008-01 | Below threshold | Pass | False |
| TC-008-02 | At threshold | Pass | True |
| TC-008-03 | Above threshold | Pass | True |
| TC-008-04 | Negative authentication test | Pass | False |
| TC-008-05 | Successful logons only | Pass | False |
| TC-008-06 | Mixed successful and failed logons | Pass | True |
| TC-008-07 | Outside lookback window | Pass | False |
| TC-008-08 | Empty target username | Pass | False |
| TC-008-09 | Different computers | Pass | False |
| TC-008-10 | Different domains | Pass | False |

Passed: 10/10

Pass rate: 100%

Validation type: Synthetic event-level testing.

Scheduled analytics rule deployment: Pending.
