# Microsoft Sentinel Analytics Rule Deployment

## 1. Project Information

| Attribute | Value |
|---|---|
| Project | Enterprise Detection Engineering |
| Author | Aziz Ahmed Kamara |
| Environment | Azure SOC Laboratory |
| Workspace | LAW-SOC |
| Endpoint | SOC-DC01 |
| Milestone | Week 2 Day 12 |
| Status | Pending verification |

## 2. Objective

Deploy four custom scheduled analytics rules
in Microsoft Sentinel to transform centralized
Windows and Sysmon telemetry into actionable
security alerts and incidents.

## 3. Architecture

Windows Security Events and Sysmon
    -> Azure Monitor Agent
    -> Data Collection Rules
    -> Log Analytics Workspace
    -> Scheduled Analytics Rules
    -> Security Alerts
    -> Security Incidents

## 4. Detection Rules

| ID | Name | MITRE ATT&CK | Severity |
|---|---|---|---|
| DET-001 | Repeated Failed Windows Logons | T1110.001 | Medium |
| DET-002 | Windows Password Spraying | T1110.003 | Medium |
| DET-003 | Suspicious PowerShell Execution | T1059.001 | Medium |
| DET-004 | Privileged Group Membership Changes | T1098.007 | High |

## 5. Analytics Configuration

| Rule | Frequency | Lookback | Threshold |
|---|---|---|---|
| DET-001 | 5 minutes | 5 minutes | Greater than 0 |
| DET-002 | 5 minutes | 15 minutes | Greater than 0 |
| DET-003 | 5 minutes | 5 minutes | Greater than 0 |
| DET-004 | 5 minutes | 5 minutes | Greater than 0 |

Incident creation: Enabled where verified.

Automated containment: Not configured.

## 6. Entity Mapping

### DET-001

- Account: TargetUserName, TargetDomainName
- Host: Computer

### DET-002

- IP: IpAddress

### DET-003

- Account: AccountName, AccountDomain
- Host: Computer

### DET-004

- Actor account: SubjectUserName, SubjectUserSid
- Added member account: MemberSid
- Host: Computer

## 7. Deployment Results

| Metric | Actual Result |
|---|---|
| Rules designed | 4 |
| Rules successfully deployed | Pending |
| Rules enabled | Pending |
| Entity mappings verified | Pending |
| Analytics health verified | Pending |
| Positive telemetry observed | Pending |
| Negative telemetry observed | Pending |
| Scheduled alerts generated | Pending |
| Incidents correlated | Pending |
| ARM templates exported | Pending |

## 8. Ingestion Performance

| Data Source | P95 Delay |
|---|---|
| Windows Security Events | Pending |
| Sysmon | Pending |

## 9. Validation Methodology

1. Verify endpoint and centralized telemetry.
2. Review detection query syntax.
3. Configure scheduled analytics rules.
4. Configure entity mapping and custom details.
5. Enable incident creation.
6. Verify active rule status.
7. Generate controlled PowerShell test activity.
8. Review security alerts and incidents.
9. Export deployment templates.
10. Document actual validation results.

## 10. Detection-as-Code Artifacts

[Analytics Rule Templates](../analytics-rules/)

[Detection Source Code](../detections/)

[Deployment Validation Report](../test-results/day12-analytics-deployment-validation.md)

## 11. Limitations

- Synthetic testing does not establish
  end-to-end scheduled alert generation.
- Initial detection windows may require tuning.
- Overlapping windows may generate repeated alerts.
- Live privileged positive testing was not performed.
- ARM template import testing remains separate.
- Automated containment is not configured.

## 12. Next Milestone

Day 13 - End-to-End Detection Validation,
Alert Generation and Analytics Rule Health.

## 13. References

- https://learn.microsoft.com/en-us/azure/sentinel/create-analytics-rules
- https://learn.microsoft.com/en-us/azure/sentinel/scheduled-rules-overview
- https://learn.microsoft.com/en-us/azure/sentinel/ingestion-delay
- https://attack.mitre.org/
