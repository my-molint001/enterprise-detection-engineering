
# INC-001 - Suspicious PowerShell Execution Investigation

## 1. Incident Information

| Attribute | Value |
|---|---|
| Investigation ID | INC-001 |
| Sentinel Incident Number | 55 |
| Analyst | Aziz Ahmed Kamara |
| Environment | Azure SOC Laboratory |
| Workspace | LAW-SOC |
| Endpoint | SOC-DC01 |
| Detection ID | DET-003 |
| Severity | Medium |
| Investigation Date | 2027-01-01 |
| Incident Status | Closed |
| Classification | Benign Positive |

## 2. Executive Summary

This investigation evaluates a Microsoft Sentinel
alert associated with suspicious PowerShell
execution detected through Sysmon process
creation telemetry.

The objective is to determine whether the alert
represents authorized laboratory validation
activity or unexplained suspicious behavior.

Final investigation outcome: Pending.

## 3. Detection Information

- Detection: DET-003
- Name: Suspicious PowerShell Execution
- Data source: Sysmon Event ID 1
- MITRE tactic: Execution
- MITRE technique: T1059.001
- Detection platform: Microsoft Sentinel

## 4. Incident Evidence

| Evidence | Actual Result |
|---|---|
| System Alert ID | Pending |
| Incident Number | Pending |
| Affected Computer | Pending |
| Executing Account | Pending |
| Process Image | Pending |
| Parent Process | Pending |
| Process GUID | Pending |
| Command Line | Pending |
| Event Generation Time | Pending |
| Event Ingestion Time | Pending |
| Alert Generation Time | Pass |

## 5. Investigation Methodology

1. Identify the DET-003 security alert.
2. Correlate the alert with its security incident.
3. Review incident severity and mapped entities.
4. Examine underlying Sysmon process telemetry.
5. Verify the authorized test marker.
6. Correlate relevant authentication events.
7. Investigate network connection activity.
8. Investigate child process activity.
9. Review account and group membership changes.
10. Reconstruct the incident timeline.
11. Determine classification and response.

## 6. Process Analysis

### Positive Control

Expected marker:
DET-003-DAY13-POSITIVE-TEST

Expected behavior:
PowerShell execution with WindowStyle Hidden.

Actual evidence: Pending.

### Negative Control

Expected marker:
DET-003-DAY13-NEGATIVE-TEST

Expected behavior:
Normal PowerShell execution without monitored
suspicious arguments.

Actual evidence: Pending.

## 7. Authentication Analysis

| Event ID | Description | Observed Count |
|---|---|---|
| 4624 | Successful Logons | Pending |
| 4625 | Failed Logons | Pending |
| 4672 | Privileged Logons | Pending |

Analysis: Pending.

## 8. Network Investigation

Process GUID: Pending.

Network telemetry coverage: Pending.

Associated network connections: Pending.

Analysis: Pending.

## 9. Child Process Investigation

Associated child processes: Pending.

Analysis: Pending.

## 10. Privilege Escalation Review

Account creation and privileged group membership
events were reviewed within the defined
investigation window.

Actual findings: Pending.

## 11. Incident Timeline

| Timestamp (UTC) | Activity | Evidence |
|---|---|---|
| Pending | Process created | Sysmon Event ID 1 |
| Pending | Event ingested | Log Analytics |
| Pending | Alert generated | SecurityAlert |
| Pending | Incident created | SecurityIncident |
| Pending | Investigation completed | Analyst review |
| Pending | Incident classified | Closure record |

## 12. MITRE ATT&CK Mapping

- Tactic: Execution (TA0002)
- Technique: Command and Scripting Interpreter
- Sub-technique: PowerShell (T1059.001)

## 13. Incident Classification

Classification: Pending.

Justification: Pending.

## 14. Incident Response

### Identification

Pending.

### Containment

Pending.

### Eradication

Pending.

### Recovery

Pending.

### Closure

Pending.

## 15. Detection Engineering Findings

- Windows Security Day 13 P95 latency: 611 seconds
- Sysmon Day 13 P95 latency: 600 seconds

These recorded measurements indicate potential
late-arriving telemetry concerns.

Additional ingestion-aware rule tuning and
regression testing are recommended.

## 16. Limitations

- Laboratory results do not establish production
  detection effectiveness.
- Missing telemetry may restrict investigation scope.
- Temporal correlation does not establish causality.
- Historical alert existence does not prove
  successful controlled testing.
- Absence of matching evidence does not establish
  absence of malicious activity.

## 17. Conclusion

Pending actual investigation results.

## 18. Supporting Queries

- [PowerShell Investigation](../queries/21-powershell-incident-investigation.kql)
- [Authentication Correlation](../queries/22-incident-authentication-correlation.kql)
- [Alert-Incident Correlation](../queries/sentinel-alert-incident-correlation.kql)
- [Network Investigation](../queries/day14-powershell-network-investigation.kql)
- [Child Process Analysis](../queries/day14-powershell-child-process-analysis.kql)
- [Unified Timeline](../queries/day14-unified-incident-timeline.kql)

## 19. Technical Evidence

[Day 14 Screenshots](../screenshots/day-14/)

## 20. References

- https://attack.mitre.org/techniques/T1059/001/
- https://learn.microsoft.com/en-us/azure/sentinel/
