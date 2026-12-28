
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

**Classification: Benign Positive — Authorized Laboratory Testing**

The observed PowerShell execution matched the DET-003 detection criteria because its command line contained the hidden-window indicator. Investigation confirmed that the activity originated from an authorized laboratory validation exercise using the DET-003-Positive-Test marker.
The detection correctly identified the configured suspicious behavior. The activity was classified as benign positive because its execution was intentional and authorized, rather than evidence of a confirmed malicious compromise.

## 10. Response

The PowerShell process creation event was reviewed in Microsoft Sentinel, including the executable image, command-line arguments, executing account and parent process information. The observed activity was correlated with the authorized laboratory test marker.
Process GUID-based network correlation and Windows authentication context were reviewed to assess related activity. Relevant evidence was documented and preserved in the investigation report and GitHub portfolio.
No containment action was taken against the authorized test process or executing account. The investigation was documented as controlled detection validation, with scheduled analytics deployment and end-to-end alert validation planned for the subsequent project phase.

## 11. Conclusion

The DET-003 detection was evaluated using synthetic process records and controlled live PowerShell activity. The investigation demonstrated how Sysmon process creation telemetry can support command-line analysis, parent-child process investigation and contextual security analysis in Microsoft Sentinel.
Synthetic validation results: 12/12.
Live endpoint validation results: 2/2.
The authorized positive test was classified according to the observed evidence. Scheduled analytics deployment, alert generation and incident creation remain separate validation milestones.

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
