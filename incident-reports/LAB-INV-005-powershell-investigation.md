
# LAB-INV-005 - PowerShell Investigation

## Investigation Overview

- Analyst: Aziz Ahmed Kamara
- Investigation ID: LAB-INV-005
- Environment: Azure SOC Laboratory
- Host: SOC-DC01
- SIEM: Microsoft Sentinel
- Initial Severity: Medium
- MITRE ATT&CK: T1059.001 - PowerShell
- Investigation Status: Pending validation

## Executive Summary

This investigation evaluates PowerShell execution
with a hidden-window argument in an authorized
laboratory environment.

The objective is to analyze endpoint and authentication
telemetry and determine whether the observed activity
is consistent with the controlled test.

## Evidence

| Evidence | Observed Value |
|---|---|
| Host | Pending |
| User | Pending |
| Event timestamp (UTC) | Pending |
| Process image | Pending |
| Parent process | Pending |
| Command line | Pending |
| Authentication activity | Pending |
| Network activity | Pending |

## Investigation Procedure

1. Identify the PowerShell process using Sysmon Event 1.
2. Extract process and user information.
3. Review related Windows authentication events.
4. Examine relevant Sysmon network telemetry.
5. Compare observed activity against the authorized test.
6. Document findings and classification.

## KQL Investigation Queries

- [PowerShell Investigation](../queries/day05-powershell-investigation.kql)
- [Authentication Investigation](../queries/day05-authentication-investigation.kql)
- [Network Investigation](../queries/day05-powershell-network-investigation.kql)

## Findings

Pending completion of live telemetry analysis.

## Classification

Expected: Benign Positive - Authorized Laboratory Test.

Final classification: Pending verification.

## Limitations

This investigation uses controlled laboratory activity.
The presence of a suspicious command-line argument
does not independently establish malicious behavior.

The investigation does not represent an actual
production security incident.

## Recommendations

- Develop a scheduled PowerShell analytics rule.
- Implement positive and negative detection tests.
- Correlate process activity using ProcessGuid.
- Evaluate false positives from administrative scripts.
- Configure entity mapping in Microsoft Sentinel.

## Evidence Repository

[Day 05 Screenshots](../screenshots/day-05/)
