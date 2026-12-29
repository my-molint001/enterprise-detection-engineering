
# DET-004 - Privileged Group Membership Changes

## 1. Detection Metadata

| Attribute | Value |
|---|---|
| Detection ID | DET-004 |
| Author | Aziz Ahmed Kamara |
| Version | 1.0.0 |
| Severity | High |
| Status | Development and validation |
| MITRE ATT&CK | T1098.007 |
| Tactics | Persistence, Privilege Escalation |
| SIEM | Microsoft Sentinel |
| Data Source | Windows Security Events |
| Table | SecurityEvent |
| Event IDs | 4728, 4732, 4756 |
| Lookback | 5 minutes |
| Proposed Frequency | 5 minutes |

## 2. Detection Objective

Identify additions to selected privileged
Windows security groups that warrant
security investigation.

The detection identifies group membership
changes using security identifiers rather
than relying solely on group names.

## 3. Required Telemetry

- Windows Security Group Management auditing
- Azure Monitor Agent
- DCR-Security-Windows
- SecurityEvent table

### Required Fields

- TimeGenerated
- Computer
- EventID
- SubjectUserName
- SubjectDomainName
- SubjectUserSid
- TargetUserName
- TargetSid
- MemberName
- MemberSid

## 4. Monitored Event IDs

| Event ID | Description |
|---|---|
| 4728 | Global security group member added |
| 4732 | Local security group member added |
| 4756 | Universal security group member added |

## 5. Monitored Privileged Groups

| Group | Identifier |
|---|---|
| Administrators | S-1-5-32-544 |
| Domain Admins | Domain SID ending in -512 |
| Schema Admins | Domain SID ending in -518 |
| Enterprise Admins | Domain SID ending in -519 |

This is an initial privileged group inventory,
not an exhaustive list.

## 6. Detection Logic

1. Retrieve recent Windows Security Events.
2. Filter group membership addition events.
3. Extract the modified group SID.
4. Compare against selected privileged group SIDs.
5. Identify the actor and affected member.
6. Return group details and detection context.

[Detection KQL](DET-004-privileged-group-changes.kql)

## 7. MITRE ATT&CK Mapping

T1098.007 - Additional Local or Domain Groups.

Reference:
https://attack.mitre.org/techniques/T1098/007/

## 8. Validation Results

| Metric | Actual Result |
|---|---|
| Synthetic Tests Designed | 12 |
| Synthetic Tests Passed | Pending |
| Synthetic Pass Rate | Pending |
| Live Negative Test | Pending |
| Live Privileged Positive Test | Not performed |
| Scheduled Analytics Deployment | Pending |
| Alert Generation | Pending |
| Incident Generation | Pending |

### Validation Artifacts

- [Synthetic Test Query](../tests/DET-004-validation.kql)
- [Synthetic Test Results](../test-results/day11-det004-validation.md)
- [Live Test Query](../tests/DET-004-live-validation.kql)
- [Live Test Results](../test-results/day11-det004-live-validation.md)

## 9. False Positive Considerations

- Approved administrative access changes
- IAM provisioning automation
- Authorized infrastructure deployment
- Emergency administrative access
- Authorized security testing

## 10. Investigation Playbook

1. Identify the modified security group.
2. Verify the group security identifier.
3. Identify the actor account.
4. Identify the added member account.
5. Review recent account creation activity.
6. Correlate identity events using SIDs.
7. Review authentication context.
8. Verify authorization.
9. Escalate unauthorized changes.
10. Document classification and response.

## 11. Sentinel Analytics Configuration

| Setting | Value |
|---|---|
| Rule Type | Scheduled |
| Frequency | 5 minutes |
| Lookback | 5 minutes |
| Threshold | Greater than 0 |
| Severity | High |
| Suppression | Off initially |

### Entity Mapping

Actor Account:
- Name: SubjectUserName
- NTDomain: SubjectDomainName
- Sid: SubjectUserSid

Affected Account:
- Sid: MemberSid

Host:
- FullName: Computer

## 12. Recommended Response

For confirmed unauthorized privileged changes:

- Preserve relevant security evidence.
- Verify the affected account and group.
- Review administrative access authorization.
- Escalate according to incident response procedures.
- Evaluate approved privilege removal or containment.
- Review related identity and endpoint activity.

Automated containment is not enabled.

## 13. Limitations

- Limited privileged group inventory.
- Nested group membership may not be detected.
- Missing audit telemetry or SIDs.
- Potential legitimate administrative changes.
- Ingestion latency.
- No live privileged positive test.
- Cloud identity roles require separate detection logic.

## 14. Investigation Evidence

- [Investigation Report](../incident-reports/LAB-INV-011-privileged-group-investigation.md)
- [Account Correlation](../queries/day11-account-group-correlation.kql)
- [Day 11 Screenshots](../screenshots/day-11/)

## 15. Version History

| Version | Description |
|---|---|
| 1.0.0 | Initial privileged group detection |

## 16. References

- https://attack.mitre.org/techniques/T1098/
- https://attack.mitre.org/techniques/T1098/007/
- https://learn.microsoft.com/en-us/azure/sentinel/
