
# DET-001 - Repeated Failed Windows Logons

## Objective

Detect repeated Windows authentication failures
associated with potential password guessing.

## Detection Configuration

| Property | Value |
|---|---|
| Detection ID | DET-001 |
| Data Table | SecurityEvent |
| Event ID | 4625 |
| Threshold | 5 failures |
| Detection Window | 5 minutes |
| Severity | Medium |
| MITRE ATT&CK | T1110.001 |
| Status | Pending deployment |

## Detection Hypothesis

Repeated failed authentication attempts against
the same account and computer may indicate
password guessing or abnormal authentication.

## Detection Logic

[KQL Detection Rule](DET-001-brute-force.kql)

## Validation Results

| Test | Expected | Actual | Status |
|---|---|---|---|
| Positive: 6 failures | Match | Pending | Pending |
| Negative: 2 failures | No match | Pending | Pending |

## Potential False Positives

- Incorrect user passwords
- Expired service account credentials
- Misconfigured applications
- Scheduled task authentication failures

## Investigation Procedure

- Identify the affected account and computer.
- Examine authentication failure codes.
- Review source IP addresses.
- Correlate with successful logons.
- Determine whether the activity was authorized.

## Limitations

The threshold requires environment-specific tuning.
Distributed and low-frequency password guessing
may not be detected.

## Deliverables

- [Detection Query](DET-001-brute-force.kql)
- [Screenshot Evidence](../screenshots/detection-validation/)

## Validation Status

- [ ] Detection query developed
- [ ] Positive test passed
- [ ] Negative test passed
- [ ] MITRE ATT&CK mapping documented
- [ ] False positives documented
- [ ] Screenshot evidence published
- [ ] Sentinel analytics rule deployed
- [ ] Live alert generation verified
