# DET-002 - Windows Password Spraying

## 1. Detection Metadata

| Attribute | Value |
|---|---|
| Detection ID | DET-002 |
| Detection Name | Windows Password Spraying |
| Author | Aziz Ahmed Kamara |
| Version | 1.0.0 |
| Severity | Medium |
| Status | Development and validation |
| MITRE ATT&CK Tactic | Credential Access |
| MITRE ATT&CK Technique | T1110.003 |
| SIEM | Microsoft Sentinel |
| Data Source | Windows Security Events |
| Table | SecurityEvent |
| Event ID | 4625 |
| Threshold | 5 distinct target accounts |
| Lookback | 15 minutes |
| Proposed Frequency | 5 minutes |

## 2. Detection Objective

Identify failed Windows authentication activity
targeting multiple distinct accounts from a
common source IP address.

This behavior may be consistent with password
spraying or legitimate shared-source
authentication failures requiring investigation.

A detection match does not establish compromise.

## 3. Required Telemetry

- Windows Security Event ID 4625
- Azure Monitor Agent
- Windows Security Events via AMA
- Log Analytics SecurityEvent table

### Required Fields

- TimeGenerated
- EventID
- Computer
- TargetUserName
- TargetDomainName
- IpAddress

## 4. Detection Logic

1. Retrieve events from the last 15 minutes.
2. Filter Windows Security Event ID 4625.
3. Exclude events without target usernames.
4. Exclude missing and unusable source addresses.
5. Normalize domain and username combinations.
6. Aggregate failed events by source IP.
7. Count distinct target accounts.
8. Return sources targeting at least five accounts.
9. Include supporting investigation evidence.

[Detection KQL](DET-002-password-spray.kql)

## 5. MITRE ATT&CK Mapping

- Tactic: Credential Access
- Technique: Brute Force
- Sub-technique: Password Spraying
- Technique ID: T1110.003

Reference:
https://attack.mitre.org/techniques/T1110/003/

## 6. Detection Validation

The detection is evaluated using 12 synthetic
event-level validation scenarios.

| Test Category | Expected Behavior |
|---|---|
| Above threshold | Match |
| At threshold | Match |
| Below threshold | No match |
| Repeated failures against one account | No match |
| Successful logons only | No match |
| Missing source IP | No match |
| Loopback source | No match |
| Outside lookback | No match |
| Separate source IPs | Separate groups |
| Mixed success and failure | Count failures only |
| Missing usernames | No match |

[Validation Query](../tests/DET-002-validation.kql)

[Validation Results](../test-results/day09-det002-validation.md)

### Validation Status

- Synthetic tests designed: 12
- Synthetic tests passed: 12/12 as documented in the validation report
- Live positive detection: Pending verification
- Scheduled analytics deployment: Pending
- Alert generation validation: Pending
- Incident generation validation: Pending

## 7. False Positive Considerations

- Shared VPN gateways
- Shared NAT addresses
- Authentication proxies
- Application configuration failures
- Expired service account credentials
- Authorized security assessments
- Identity synchronization problems

## 8. Investigation Playbook

1. Identify the reported source IP.
2. Review the number of distinct target accounts.
3. Examine total failed authentication attempts.
4. Identify affected computers.
5. Review the authentication timeline.
6. Examine failure status and logon types.
7. Check for subsequent successful logons.
8. Determine whether the source is shared.
9. Review related endpoint and identity activity.
10. Document findings and escalate if appropriate.

## 9. Supporting Investigation Queries

- [Source IP Coverage](../queries/authentication-source-ip-coverage.kql)
- [Historical Password Spray Hunting](../queries/20-password-spray-hunting.kql)
- [Source IP Investigation](../queries/day09-source-ip-investigation.kql)
- [Successful Logon Correlation](../queries/day09-password-spray-success-correlation.kql)

## 10. Recommended Response

For confirmed suspicious authentication activity:

- Escalate according to incident response procedures.
- Review affected account authentication history.
- Evaluate authorized account protection measures.
- Preserve relevant authentication evidence.
- Document response actions and decisions.

Automated containment is not enabled in this lab.

## 11. Sentinel Analytics Configuration

| Setting | Value |
|---|---|
| Rule Type | Scheduled |
| Frequency | 5 minutes |
| Lookback | 15 minutes |
| Alert Threshold | Greater than 0 |
| Severity | Medium |
| Suppression | Off initially |
| Incident Creation | Planned |

### Entity Mapping

- Entity Type: IP
- Identifier: Address
- KQL Column: SourceIP

### Custom Details

- DetectionID
- FailedAttempts
- TargetedAccounts
- AccountList
- TargetedComputers
- FirstSeen
- LastSeen

## 12. Detection Limitations

- Missing source addresses reduce coverage.
- Distributed sources may not meet the threshold.
- Slow activity may fall outside the lookback.
- Shared source addresses can increase false positives.
- Windows-only telemetry limits cloud identity coverage.
- AccountList is capped at 100 distinct values.
- Different identity representations may inflate counts.
- Overlapping query windows may generate duplicate alerts.
- Synthetic testing does not prove production effectiveness.

## 13. Technical Evidence

[Day 09 Screenshots](../screenshots/day-09/)

## 14. Version History

| Version | Description |
|---|---|
| 1.0.0 | Initial password spray detection and synthetic validation |

## 15. References

- https://attack.mitre.org/techniques/T1110/003/
- https://learn.microsoft.com/en-us/azure/sentinel/
- https://learn.microsoft.com/en-us/azure/azure-monitor/reference/tables/securityevent
