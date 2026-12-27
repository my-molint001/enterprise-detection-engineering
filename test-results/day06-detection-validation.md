# Day 06 — Authentication and Detection Validation Report

| ID | Test | Expected | Actual | Status |
|---|---|---|---|---|
| Q11 | Failed logons by account | Target-account groups | Preflight grouped by host/event ID | Rerun required |
| Q12 | Failed logons by IP | Source-IP groups | Historical IP analysis shown | Reverify corrected query |
| Q13 | Authentication trends | Event counts over time | Trend shown | Observed |
| Q14 | Authentication comparison | Success/failure rates | Historical rates shown | Reverify corrected query |
| DET-001 | Live detection prototype | Qualifying failure cluster | No qualifying match in capture | Positive test pending |
| TC-001 | Four failures | No match | No match | Pass |
| TC-002 | Five failures | Match | Match | Pass |
| TC-003 | Six failures | Match | Match | Pass |
| TC-004 | Event-level positive | Match | Match | Pass |
| TC-005 | Event-level negative | No match | No match | Pass |
| TC-006 | Event-level boundary | Match | Match | Pass |
| TC-007 | Successful logons only | No match | No match | Pass |

## Summary
- Synthetic test outcomes matched: 7 of 7
- Captured synthetic outcome pass rate: 100%
- Live positive detection: Not yet validated
- Scheduled analytics rule and incident: Not yet validated

## Evidence
- [Threshold test results](../screenshots/day-07/06-detection-test-results.png)
- [Event-level test results](../screenshots/day-06/07-brute-force-event-level-test.png)
- [Live prototype capture](../screenshots/day-06/05-brute-force-prototype.png)

## Limitations
Historical screenshots do not identify the exact executed
query revision. Synthetic test outcomes do not prove
end-to-end Sentinel alert generation. Fixed five-minute
buckets can split related authentication failures.
