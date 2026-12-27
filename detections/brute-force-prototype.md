
# DET-001 - Brute Force Detection Prototype

## Detection Overview

| Attribute | Configuration |
|---|---|
| Detection ID | DET-001 |
| Author | Aziz Ahmed Kamara |
| Detection Name | Repeated Failed Windows Logons |
| Platform | Microsoft Sentinel |
| Workspace | LAW-SOC |
| Data Source | Windows Security Events |
| Table | SecurityEvent |
| Event ID | 4625 |
| Suggested Severity | Medium |
| Detection Threshold | 5 |
| Detection Window | 5 minutes |
| Historical Lookback | 24 hours |
| MITRE Tactic | Credential Access |
| MITRE Technique | T1110.001 |
| Status | Prototype |

## Objective

Identify repeated failed Windows authentication
attempts associated with a target account and host.

## Detection Hypothesis

Repeated authentication failures against the same
account within a short period may indicate password
guessing or unauthorized authentication activity.

## Required Telemetry

- Windows Security Event ID 4625
- Computer
- TargetUserName
- TargetDomainName
- TimeGenerated
- IpAddress, when available

## Detection Logic

1. Retrieve Windows Security Events.
2. Filter Event ID 4625.
3. Identify the targeted account.
4. Group events by host, account and five-minute bucket.
5. Count failed authentication attempts.
6. Return groups with five or more failures.

## KQL Detection

[DET-001 Detection Prototype](DET-001-brute-force-prototype.kql)

## MITRE ATT&CK Mapping

- Tactic: Credential Access (TA0006)
- Technique: Brute Force (T1110)
- Sub-technique: Password Guessing (T1110.001)

## Validation Tests

| Test case | Expected | Actual | Status |
|---|---|---|---|
| TC-001: Four failures | No match | No match | Pass |
| TC-002: Five failures | Match | Match | Pass |
| TC-003: Six failures | Match | Match | Pass |
| TC-004: Event-level positive | Match | Match | Pass |
| TC-005: Event-level negative | No match | No match | Pass |
| TC-006: Event-level boundary | Match | Match | Pass |
| TC-007: Success only | No match | No match | Pass |

Seven captured synthetic outcomes matched expectations.
A live positive test and scheduled rule validation remain pending.

[Validation report](../test-results/day06-detection-validation.md)

## Test Queries

- [Boundary Test](../tests/DET-001-boundary-test.kql)
- [Event-Level Test](../tests/DET-001-event-level-test.kql)

## Potential False Positives

- Legitimate password entry errors
- Expired service account credentials
- Misconfigured scheduled tasks
- Applications using outdated credentials
- Authentication configuration problems

## Investigation Procedure

1. Identify the targeted account.
2. Review authentication timestamps.
3. Examine source IP addresses, when available.
4. Review logon types and failure codes.
5. Investigate related successful authentication.
6. Determine whether the activity is authorized.
7. Escalate unexplained suspicious activity.

## Limitations

- Fixed time buckets can split related failures.
- Local authentication may not contain source IP data.
- Low-frequency password guessing may evade the threshold.
- A detection match does not establish malicious intent.
- The threshold requires environment-specific tuning.
- Scheduled analytics rule deployment remains pending.

## Technical Evidence

[Day 06 Screenshots](../screenshots/day-06/)

## Next Steps

- Refine the detection query.
- Evaluate scheduling and ingestion latency.
- Configure Microsoft Sentinel analytics rules.
- Implement entity mapping.
- Validate alert and incident generation.

## References

- https://attack.mitre.org/techniques/T1110/001/
- https://learn.microsoft.com/en-us/kusto/query/
