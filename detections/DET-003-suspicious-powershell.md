
# DET-003 - Suspicious PowerShell Execution

## 1. Detection Metadata

| Attribute | Value |
|---|---|
| Detection ID | DET-003 |
| Author | Aziz Ahmed Kamara |
| Version | 1.0.0 |
| Severity | Medium |
| Status | Development and validation |
| MITRE ATT&CK Tactic | Execution |
| MITRE ATT&CK Technique | T1059.001 |
| SIEM | Microsoft Sentinel |
| Data Source | Sysmon |
| Table | Event |
| Event ID | 1 |
| Lookback | 5 minutes |
| Proposed Frequency | 5 minutes |

## 2. Detection Objective

Identify PowerShell process execution containing
selected suspicious command-line indicators
that warrant security investigation.

A detection match does not independently
establish malicious activity.

## 3. Required Telemetry

- Sysmon Event ID 1
- Azure Monitor Agent
- DCR-Sysmon-Windows
- Log Analytics Event table

### Required Fields

- TimeGenerated
- Computer
- EventID
- EventLog
- RenderedDescription or equivalent event data
- Image
- CommandLine
- ParentImage
- User
- ProcessGuid
- ParentProcessGuid

## 4. Detection Logic

1. Retrieve Sysmon events from the last five minutes.
2. Filter process creation events.
3. Extract process and command-line fields.
4. Identify powershell.exe or pwsh.exe.
5. Normalize command-line capitalization.
6. Evaluate selected suspicious indicators.
7. Return matching events and detection reasons.
8. Include supporting process investigation context.

[Detection KQL](DET-003-suspicious-powershell.kql)

## 5. Detection Indicators

- EncodedCommand
- WindowStyle Hidden
- ExecutionPolicy Bypass

The indicators are behavioral signals rather
than proof of malicious intent.

## 6. MITRE ATT&CK Mapping

- Tactic: Execution
- Technique: Command and Scripting Interpreter
- Sub-technique: PowerShell
- Technique ID: T1059.001

Reference:
https://attack.mitre.org/techniques/T1059/001/

## 7. Validation Results

| Metric | Actual Result |
|---|---|
| Synthetic Tests Designed | 12 |
| Synthetic Tests Passed | 12/12 |
| Synthetic Pass Rate | 100% of captured fixtures |
| Live Positive Test | 	Local observed; cloud NO DATA |
| Live Negative Test | Local observed; cloud NO DATA |
| Scheduled Analytics Deployment | Pending |
| Alert Generation | Pending |
| Incident Generation | Pending |

### Validation Artifacts

- [Synthetic Test Query](../tests/DET-003-validation.kql)
- [Synthetic Test Results](../test-results/day10-det003-validation.md)
- [Live Test Query](../tests/DET-003-live-validation.kql)
- [Live Test Results](../test-results/day10-det003-live-validation.md)

## 8. False Positive Considerations

- Authorized administration
- Software deployment
- Endpoint management automation
- Scheduled maintenance
- Legitimate encoded scripts
- Authorized security testing

## 9. Investigation Playbook

1. Identify the affected endpoint.
2. Review the executing user.
3. Examine the command-line arguments.
4. Determine the detection reason.
5. Review the parent process.
6. Correlate process GUIDs.
7. Investigate related network activity.
8. Review authentication context.
9. Determine whether execution was authorized.
10. Document classification and response.

## 10. Investigation Artifacts

- [Process Investigation](../queries/day10-powershell-process-investigation.kql)
- [Parent-Child Correlation](../queries/day10-parent-child-process-correlation.kql)
- [Network Investigation](../queries/day10-powershell-network-investigation.kql)
- [Authentication Context](../queries/day10-powershell-authentication-context.kql)
- [Investigation Report](../incident-reports/LAB-INV-010-powershell-investigation.md)

## 11. Sentinel Analytics Configuration

| Setting | Value |
|---|---|
| Rule Type | Scheduled |
| Frequency | 5 minutes |
| Lookback | 5 minutes |
| Alert Threshold | Greater than 0 |
| Severity | Medium |
| Suppression | Off initially |
| Incident Creation | Planned |

### Entity Mapping

Host:
- FullName: Computer

Account:
- Name: AccountName
- NTDomain: AccountDomain

### Custom Details

- DetectionID
- Image
- CommandLine
- ParentImage
- ProcessGuid
- ParentProcessGuid
- DetectionReason
- User

## 12. Recommended Response

For confirmed unauthorized suspicious execution:

- Preserve relevant evidence.
- Review endpoint and identity activity.
- Escalate according to incident response procedures.
- Evaluate authorized containment actions.
- Document investigation findings.

Automated containment is not enabled.

## 13. Detection Limitations

- Limited command-line indicator coverage.
- Missing process telemetry.
- Alternative argument syntax.
- Renamed executables.
- Legitimate administrative activity.
- Ingestion delays.
- Limited script content visibility.
- Synthetic testing does not prove production effectiveness.

## 14. Technical Evidence

[Day 10 Screenshots](../screenshots/day-10/)

## 15. Version History

| Version | Description |
|---|---|
| 1.0.0 | Initial PowerShell detection and validation |

## 16. References

- https://attack.mitre.org/techniques/T1059/001/
- https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon
- https://learn.microsoft.com/en-us/azure/sentinel/
