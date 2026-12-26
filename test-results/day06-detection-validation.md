# Day 06 - Authentication and Detection Validation Report

| ID | Test | Result | Observations |
|---|---|---|---|
| Q11 | Failed logons by account | Pass | Not recorded |
| Q12 | Failed logons by source IP | Pass | Not recorded |
| Q13 | Authentication trends | Pass | Not recorded |
| Q14 | Authentication comparison | Pass | Not recorded |
| DET-001 | Live detection prototype | Pass | Not recorded |
| TC-001 | Four failures — below threshold | Pending | Not recorded |
| TC-002 | Five failures — at threshold | Pending | Not recorded |
| TC-003 | Six failures — above threshold | Pass | Not recorded |
| TC-004 | Event-level positive test | Pass | Not recorded |
| TC-005 | Event-level negative test | Fail | Not recorded |
| TC-006 | Event-level boundary test | Pass | Not recorded |
| TC-007 | Successful logons only | Pass | Not recorded |

## Summary

- Passed: 9
- Failed: 1
- Total checks: 12
- Pass coverage: 75%

## Limitations

Synthetic tests do not establish end-to-end Sentinel alert generation. Scheduled analytics rule deployment remains pending.
