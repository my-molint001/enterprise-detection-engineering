
# LAB-INV-010 - Suspicious PowerShell Investigation

## 1. Investigation Information

| Attribute | Details |
|---|---|
| Investigation ID | LAB-INV-010 |
| Analyst | Aziz Ahmed Kamara |
| Detection ID | DET-003 |
| Detection Name | Suspicious PowerShell Execution |
| Environment | Authorized Azure SOC Laboratory |
| SIEM | Microsoft Sentinel |
| Workspace | LAW-SOC |
| Endpoint | SOC-DC01 |
| Severity | Medium |
| MITRE ATT&CK | T1059.001 |
| Investigation Date | [Actual date] |
| Status | Pending |

## 2. Executive Summary

This investigation evaluates PowerShell process
execution recorded by Sysmon and collected in
Microsoft Sentinel.

The investigation uses controlled positive and
negative PowerShell tests to evaluate DET-003
detection behavior and examine process,
authentication and network context.

## 3. Observed Evidence

| Evidence Field | Actual Observation |
|---|---|
| Computer | Pending |
| Executing User | Pending |
| Process Image | Pending |
| Command Line | Pending |
| Parent Image | Pending |
| Parent Command Line | Pending |
| Process GUID | Pending |
| Parent Process GUID | Pending |
| Process Hash | Pending |
| Detection Reason | Pending |
| First Observed UTC | Pending |
| Network Activity | Pending |
| Authentication Context | Pending |

## 4. Investigation Timeline

| Timestamp UTC | Activity | Observation |
|---|---|---|
| Pending | Normal PowerShell execution | Negative test |
| Pending | Hidden PowerShell execution | Positive test |
| Pending | Sysmon process creation | Event ID 1 |
| Pending | Centralized telemetry ingestion | LAW-SOC |
| Pending | DET-003 evaluation | Pending |
| Pending | Investigation completed | Pending |

## 5. Investigation Methodology

1. Verified Sysmon process telemetry.
2. Reviewed normal PowerShell activity.
3. Executed authorized positive and negative tests.
4. Located test markers in Microsoft Sentinel.
5. Evaluated DET-003 detection logic.
6. Reviewed process command-line arguments.
7. Investigated the parent-child relationship.
8. Correlated process GUIDs with network events.
9. Reviewed Windows authentication context.
10. Documented findings and classification.

## 6. Detection Validation

| Metric | Actual Result |
|---|---|
| Synthetic Tests Designed | 12 |
| Synthetic Tests Passed | Pending |
| Synthetic Tests Failed | Pending |
| Synthetic Pass Rate | Pending |
| Live Positive Test | Pending |
| Live Negative Test | Pending |
| Scheduled Analytics Deployment | Pending |

## 7. Analysis

[Describe the actual process activity, detection
reason, parent process, executing account,
network correlation and authentication findings.]

## 8. MITRE ATT&CK Mapping

T1059.001 - Command and Scripting Interpreter:
PowerShell.

The mapping describes the behavior evaluated
by the detection. It does not independently
establish malicious intent.

## 9. Classification

**Authorized Laboratory Testing — Cloud detection pending.**

The local Sysmon positive test contained the hidden-window
PowerShell indicator and the DET-003-Positive-Test marker.
This was an authorized laboratory exercise, not evidence
of confirmed malicious activity. The captured Sentinel
validation returned NO DATA for both cases. A successful
cloud detection match has not yet been established.

## 10. Response

Local Sysmon process creation evidence was preserved.
The original cloud validation query was reviewed and
returned no observed test events. No containment action
is documented. The next action is to correlate the exact
child ProcessGuids in LAW-SOC, verify parsed fields and
retest the detection logic. Network and authentication
correlation remain pending unless separately verified.

## 11. Conclusion

Synthetic validation: 12/12 expected outcomes matched.
Local controlled endpoint events: 2/2 observed.
Cloud validation: NO DATA for both captured tests.
Scheduled alert and incident generation: Pending.

## 12. Recommendations

- Continue monitoring PowerShell process activity.
- Review legitimate administrative execution.
- Improve command-line detection coverage.
- Evaluate false positives before production use.
- Validate scheduled analytics and alert generation.
- Consider PowerShell script block telemetry.

## 13. Supporting Evidence

- [Detection Rule](../detections/DET-003-suspicious-powershell.kql)
- [Detection Documentation](../detections/DET-003-suspicious-powershell.md)
- [Synthetic Validation](../test-results/day10-det003-validation.md)
- [Live Validation](../test-results/day10-det003-live-validation.md)
- [Process Investigation](../queries/day10-powershell-process-investigation.kql)
- [Parent-Child Correlation](../queries/day10-parent-child-process-correlation.kql)
- [Network Investigation](../queries/day10-powershell-network-investigation.kql)
- [Screenshots](../screenshots/day-10/)
