# Day 07 — DET-001 Regression Testing

Detection: Repeated Failed Windows Logons (DET-001)
MITRE ATT&CK: T1110.001 — Password Guessing
Source: SecurityEvent 4625
Threshold: Five failures per fixed five-minute bucket
Severity: Medium (proposed)
Status: Prototype

| Test ID | Scenario | Expected | Actual | Status |
|---|---|---|---|---|
| TC-001 | Four failures | No match | No match | Pass |
| TC-002 | Five failures | Match | Match | Pass |
| TC-003 | Six failures | Match | Match | Pass |
| TC-004 | Event-level positive | Match | Match | Pass |
| TC-005 | Event-level negative | No match | No match | Pass |
| TC-006 | Event-level boundary | Match | Match | Pass |
| TC-007 | Successful logons only | No match | No match | Pass |

## Results
Seven of seven captured synthetic fixture outcomes
matched expected results (100% for these fixtures).

## Evidence
- [Threshold tests](../screenshots/day-07/06-detection-test-results.png)
- [Event-level tests](../screenshots/day-06/07-brute-force-event-level-test.png)
- [Day 6 validation report](day06-detection-validation.md)
- [Detection prototype](../detections/DET-001-brute-force-prototype.kql)
- [Boundary test query](../tests/DET-001-boundary-test.kql)
- [Event-level test query](../tests/DET-001-event-level-test.kql)

## Limitations
The screenshots do not show the exact executed revision.
The fixed time buckets can miss cross-boundary clusters.
Live positive matching, scheduled rule execution, alert
creation and incident generation are not yet verified.
