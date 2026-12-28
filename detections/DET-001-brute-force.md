# DET-001 - Repeated Failed Windows Logons

## 1. Detection Metadata

| Attribute | Value |
|---|---|
| Detection ID | DET-001 |
| Detection Name | Repeated Failed Windows Logons |
| Author | Aziz Ahmed Kamara |
| Version | 1.0.0 |
| Severity | Medium |
| Status | Development and validation |
| MITRE ATT&CK Tactic | Credential Access |
| MITRE ATT&CK Technique | T1110.001 - Password Guessing |
| SIEM | Microsoft Sentinel |
| Data Source | Windows Security Events |
| Table | SecurityEvent |
| Event ID | 4625 |
| Threshold | 5 failed authentication attempts |
| Lookback | 5 minutes |
| Proposed Frequency | 5 minutes |

## 2. Detection Objective

Identify repeated failed Windows authentication
attempts targeting the same account and computer.

This behavior may indicate password guessing,
incorrect credentials or another authentication
configuration problem requiring investigation.

## 3. Threat Scenario

An unauthorized party attempting to guess an
account password may generate repeated failed
authentication events.

Windows Security Event ID 4625 provides telemetry
that can support identification of this behavior.

A detection match is not proof of compromise.

## 4. Required Telemetry

- Windows Security Event ID 4625
- Azure Monitor Agent
- Windows Security Events via AMA connector
- Log Analytics SecurityEvent table

### Required Fields

- TimeGenerated
- Computer
- TargetUserName
- TargetDomainName
- IpAddress
- EventID

## 5. Detection Logic

1. Retrieve events from the previous five minutes.
2. Filter Windows Security Event ID 4625.
3. Exclude events without a target username.
4. Group by computer, target username and domain.
5. Count failed authentication attempts.
6. Collect available source IP addresses.
7. Return groups with at least five failures.
8. Add detection metadata.

[Detection KQL](DET-001-brute-force.kql)

## 6. MITRE ATT&CK Mapping

- Tactic: Credential Access
- Technique: Brute Force
- Sub-technique: Password Guessing
- Technique ID: T1110.001

Reference:
https://attack.mitre.org/techniques/T1110/001/

## 7. Detection Validation

The detection is evaluated using synthetic
positive, negative and boundary test cases.

| Test Category | Expected Behavior |
|---|---|
| Below threshold | No match |
| At threshold | Match |
| Above threshold | Match |
| Successful logons only | No match |
| Mixed success and failure | Count failures only |
| Outside lookback | No match |
| Empty target username | No match |
| Different computers | Separate groups |
| Different domains | Separate groups |

[Automated Validation Query](../tests/DET-001-validation.kql)

[Validation Results](../test-results/day08-det001-validation.md)

### Validation Status

- Synthetic tests passed: Pending actual results
- Live telemetry verification: Pending
- Scheduled analytics deployment: Pending
- Alert generation validation: Pending
- Incident generation validation: Pending

## 8. False Positive Considerations

- Forgotten passwords
- Expired credentials
- Stale cached credentials
- Service account authentication failures
- Scheduled task authentication failures
- Application authentication errors
- Authorized security testing

## 9. Investigation Playbook

1. Identify the affected account.
2. Review the target computer.
3. Examine source IP information.
4. Review logon types and failure codes.
5. Identify the authentication time range.
6. Check for successful authentication afterward.
7. Determine whether the account is privileged.
8. Review related endpoint and identity activity.
9. Confirm whether the activity is authorized.
10. Document findings and escalate if necessary.

## 10. Supporting Investigation Queries

[Historical Detection Validation](../queries/day08-det001-historical-validation.kql)

[Failed Then Successful Logons](../queries/19-failed-then-successful-logons.kql)

## 11. Recommended Response

For confirmed suspicious authentication activity:

- Escalate according to the incident response process.
- Review account exposure and authentication history.
- Consider authorized account protection measures.
- Preserve relevant authentication evidence.
- Document response actions and decisions.

Automated containment is not enabled in this lab.

## 12. Sentinel Analytics Rule Configuratio

- Rule type: Scheduled
- Workspace: LAW-SOC
- Severity: Medium
- MITRE ATT&CK: T1110.001
- Detection threshold: 5 failed logons
- Proposed query frequency: 5 minutes
- Proposed lookback: 5 minutes
- Alert threshold: Greater than 0 matching results
- Entity mapping: Account and Host
- Incident creation: Enabled when deployed
- Deployment and alert validation: Planned for Day 12
- Configuration evidence: [Screenshot 11](../screenshots/day-08/11-day08-sentinel-analytics-rule-preparation.png)

### Entity Mapping

- Account Name: TargetUserName
- Account NTDomain: TargetDomainName
- Host FullName: Computer

### Custom Details

- FailedAttempts
- FirstSeen
- LastSeen
- DetectionID
- SourceIPs

## 13. Limitations

- Missing telemetry reduces detection coverage.
- Source IP information may be unavailable.
- Slow password guessing may evade the threshold.
- Password spraying requires separate detection logic.
- Failures across computers are evaluated separately.
- Ingestion delays may affect scheduled detection.
- Synthetic validation does not prove production
  detection effectiveness.

## 14. Technical Evidence

[Day 08 Screenshots](../screenshots/day-08/)

## 15. Version History

| Version | Description |
|---|---|
| 0.1.0 | Initial Day 6 detection prototype |
| 1.0.0 | Configurable lookback, threshold, grouping, metadata and expanded validation |

## 16. References

- https://attack.mitre.org/techniques/T1110/001/
- https://learn.microsoft.com/en-us/azure/sentinel/
- https://learn.microsoft.com/en-us/azure/azure-monitor/reference/tables/securityevent





