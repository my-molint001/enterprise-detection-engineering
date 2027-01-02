# DET-005 - Failed Logons Followed by Successful Authentication

## Detection Metadata

| Attribute | Value |
|---|---|
| Detection ID | DET-005 |
| Author | Aziz Ahmed Kamara |
| Version | 1.0.0 |
| Platform | Microsoft Sentinel |
| Language | KQL |
| Severity | High |
| Status | Testing |
| Data Source | Windows Security Events |
| Table | SecurityEvent |

## Detection Objective

Identify repeated failed authentication attempts
followed by successful authentication to the same
account on the same computer.

## Required Telemetry

- Event ID 4625 - Failed Logon
- Event ID 4624 - Successful Logon
- Event ID 4672 - Supporting Privileged Logon Context

Required fields:

- TimeGenerated
- Computer
- TargetUserName
- TargetDomainName

Enrichment fields:

- IpAddress
- LogonType
- TargetLogonId

## Detection Logic

1. Collect authentication events.
2. Normalize account and computer identifiers.
3. Separate failed and successful logons.
4. Correlate records using account and computer.
5. Require failures to precede successful authentication.
6. Apply a 15-minute behavioral correlation window.
7. Require at least five failed logons.
8. Enrich the resulting detection records.

## MITRE ATT&CK

- T1110.001 - Password Guessing
- T1078 - Valid Accounts (related hypothesis)

## Analytics Configuration

| Setting | Value |
|---|---|
| Frequency | 5 minutes |
| Search Window | 45 minutes |
| Correlation Window | 15 minutes |
| Failure Threshold | 5 |
| Alert Threshold | Greater than 0 |

## Validation Results

| Test Type | Result |
|---|---|
| Synthetic Tests | Pending / 12 |
| Historical Detection Matches | Pending |
| Live Telemetry | Pending |
| Scheduled Alert Validation | Pending |

## False Positives

- Legitimate password mistakes
- Expired credentials
- Misconfigured service accounts
- Authorized administrative testing
- Automated authentication retries

## Investigation Playbook

1. Review failed authentication attempts.
2. Identify the successful authentication event.
3. Review affected account and computer.
4. Compare authentication source IP addresses.
5. Review logon type.
6. Investigate privileged authentication context.
7. Establish whether activity was authorized.
8. Document classification and response.

## Limitations

- Requires reliable authentication telemetry.
- Same-host correlation may miss distributed activity.
- Source IP data may be incomplete.
- Overlapping evaluations may generate duplicate alerts.
- Detection matches do not establish account compromise.

## Supporting Artifacts

- [KQL Detection](DET-005-failed-then-successful-logons.kql)
- [Synthetic Tests](../tests/DET-005-validation.kql)
- [Validation Report](../test-results/day15-det005-validation.md)
- [Live Validation](../test-results/day15-det005-live-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-015-authentication-correlation.md)
- [Screenshots](../screenshots/day-15/)

## Version History

| Version | Description |
|---|---|
| 1.0.0 | Initial multi-event correlation detection |

## References

- https://attack.mitre.org/techniques/T1110/001/
- https://attack.mitre.org/techniques/T1078/
- https://learn.microsoft.com/en-us/kusto/query/join-operator

