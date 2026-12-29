# DET-003 Live Endpoint and Cloud Validation

Analyst: Aziz Ahmed Kamara
Test date: December 28, 2026
Host: SOC-DC01
Workspace: LAW-SOC

| Test | Expected detection | Local Sysmon Event 1 | Cloud observed events | Cloud result |
|---|---|---|---:|---|
| Positive | True | Observed | 0 | NO DATA |
| Negative | False | Observed | 0 | NO DATA |

## Validation Summary
- Synthetic tests: 12/12 captured outcomes matched.
- Controlled endpoint events: Both observed locally.
- Original cloud validation: NO DATA for both cases.
- Cloud positive and negative validation: Pending.
- Scheduled alert and incident validation: Pending.

## Evidence
- [Positive local event](../screenshots/day-10/09-day10-controlled-powershell-test-execution.png)
- [Negative local event](../screenshots/day-10/11-day10-sysmon-negative-test-event.png)
- [Original cloud validation](../screenshots/day-10/13-day10-det003-live-validation-results.png)
- [Synthetic validation](day10-det003-validation.md)

## Next steps
Correlate the original Sysmon child ProcessGuids with
raw LAW-SOC Event records. Verify field extraction and
indicator behavior before enabling DET-003.
