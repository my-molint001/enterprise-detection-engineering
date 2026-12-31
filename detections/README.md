# Detection Engineering Library

This library contains version-controlled security
detections developed for Microsoft Sentinel.

## Detection Inventory

| ID | Detection | MITRE ATT&CK | Severity | Status |
|---|---|---|---|---|
| DET-001 | [Repeated Failed Windows Logons](DET-001-brute-force.md) | T1110.001 | Medium | Synthetic validation passed — deployment pending |
| DET-002 | Password Spray Detection | T1110.003 | Medium | Planned |
| DET-003 | Suspicious PowerShell Execution | T1059.001 | Medium | Planned |
| DET-004 | Privileged Group Membership Changes | T1098 | High | Planned |

| ID | Detection | MITRE ATT&CK | Severity | Status |
|---|---|---|---|---|
| DET-001 | [Repeated Failed Windows Logons](DET-001-brute-force.md) | T1110.001 | Medium | Synthetic validation passed |
| DET-002 | [Windows Password Spraying](DET-002-password-spray.md) | T1110.003 | Medium | Synthetic validation passed — deployment pending|
| DET-003 | Suspicious PowerShell Execution | T1059.001 | Medium | Planned |
| DET-004 | Privileged Group Membership Changes | T1098 | High | Planned |

## DET-002 Technical Artifacts

- [Detection KQL](DET-002-password-spray.kql)
- [Detection Documentation](DET-002-password-spray.md)
- [Validation Query](../tests/DET-002-validation.kql)
- [Validation Results](../test-results/day09-det002-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-009-password-spray-investigation.md)
- [Historical Hunting](../queries/20-password-spray-hunting.kql)

## DET-001 Technical Artifacts

- [Detection KQL](DET-001-brute-force.kql)
- [Detection Documentation](DET-001-brute-force.md)
- [Validation Query](../tests/DET-001-validation.kql)
- [Validation Results](../test-results/day08-det001-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-008-brute-force-investigation.md)

## Detection Lifecycle

1. Threat research
2. Telemetry identification
3. Detection design
4. KQL implementation
5. Synthetic validation
6. Live telemetry verification
7. Analytics rule deployment
8. Alert and incident validation
9. Detection tuning
10. Continuous maintenance


## Detection Inventory

| ID | Detection | MITRE ATT&CK | Severity | Status |
|---|---|---|---|---|
| DET-001 | [Repeated Failed Windows Logons](DET-001-brute-force.md) | T1110.001 | Medium | Synthetic validation passed |
| DET-002 | [Windows Password Spraying](DET-002-password-spray.md) | T1110.003 | Medium | Synthetic validation passed |
| DET-003 | [Suspicious PowerShell Execution](DET-003-suspicious-powershell.md) | T1059.001 | Medium | Synthetic and live telemetry validation passed — deployment pending |
| DET-004 | Privileged Group Membership Changes | T1098 | High | Planned |

## DET-003 Technical Artifacts

- [Detection KQL](DET-003-suspicious-powershell.kql)
- [Detection Documentation](DET-003-suspicious-powershell.md)
- [Synthetic Validation Query](../tests/DET-003-validation.kql)
- [Synthetic Validation Results](../test-results/day10-det003-validation.md)
- [Live Validation Query](../tests/DET-003-live-validation.kql)
- [Live Validation Results](../test-results/day10-det003-live-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-010-powershell-investigation.md)


## Detection Inventory

| ID | Detection | MITRE ATT&CK | Severity | Status |
|---|---|---|---|---|
| DET-001 | [Repeated Failed Windows Logons](DET-001-brute-force.md) | T1110.001 | Medium | Synthetic validation passed |
| DET-002 | [Windows Password Spraying](DET-002-password-spray.md) | T1110.003 | Medium | Synthetic validation passed |
| DET-003 | [Suspicious PowerShell Execution](DET-003-suspicious-powershell.md) | T1059.001 | Medium | Synthetic validation passed |
| DET-004 | [Privileged Group Membership Changes](DET-004-privileged-group-changes.md) | T1098.007 | High |Synthetic positive and negative tests passed; live negative validation passed; Deployed and enabled.


## Detection Engineering Inventory

| ID | Detection | MITRE ATT&CK | Severity | Deployment |
|---|---|---|---|---|
| DET-001 | Repeated Failed Windows Logons | T1110.001 | Medium | Deployed and enabled |
| DET-002 | Windows Password Spraying | T1110.003 | Medium | Deployed and enabled |
| DET-003 | Suspicious PowerShell Execution | T1059.001 | Medium | Deployed and enabled |
| DET-004 | Privileged Group Membership Changes | T1098.007 | High | Deployed and enabled |

## Scheduled Analytics Deployment

The four detection rules are configured for
Microsoft Sentinel scheduled analytics.

Deployment evidence and validation results:

- [Analytics Deployment Documentation](../docs/sentinel-analytics-rules.md)
- [Analytics Rule Templates](../analytics-rules/)
- [Deployment Validation](../test-results/day12-analytics-deployment-validation.md)
- [Technical Screenshots](../screenshots/day-12/)


## DET-004 Technical Artifacts

- [Detection KQL](DET-004-privileged-group-changes.kql)
- [Detection Documentation](DET-004-privileged-group-changes.md)
- [Synthetic Validation Query](../tests/DET-004-validation.kql)
- [Synthetic Validation Results](../test-results/day11-det004-validation.md)
- [Live Validation Query](../tests/DET-004-live-validation.kql)
- [Live Validation Results](../test-results/day11-det004-live-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-011-privileged-group-investigation.md)



