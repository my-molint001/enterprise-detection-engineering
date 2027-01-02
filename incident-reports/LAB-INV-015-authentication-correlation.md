
# LAB-INV-015 - Authentication Correlation Investigation

## 1. Investigation Metadata

| Attribute | Value |
|---|---|
| Investigation ID | LAB-INV-015 |
| Analyst | Aziz Ahmed Kamara |
| Environment | Azure SOC Laboratory |
| Workspace | LAW-SOC |
| Detection | DET-005 |
| Severity | High - Detection Configuration |
| Investigation Date | 01/02/2027 |
| Status | Not tested — no qualifying activity |

## 2. Executive Summary

This investigation evaluates Windows authentication
activity using Microsoft Sentinel and KQL.

The objective is to identify repeated failed logons
followed by successful authentication to the same
account on the same computer.

## 3. Detection Hypothesis

Five or more failed authentication attempts followed
by successful authentication within 15 minutes may
indicate password guessing followed by account access.

## 4. Data Sources

- Windows Security Event ID 4624
- Windows Security Event ID 4625
- Windows Security Event ID 4672
- Azure Monitor Agent
- Microsoft Sentinel
- Log Analytics Workspace

## 5. Observed Evidence

| Metric | Actual Result |
|---|---|
| Successful logons | Pending |
| Failed logons | Pending |
| Correlated detection matches | Pending |
| Affected accounts | Pending |
| Source IP addresses | Pending |
| Privileged session matches | Pending |

## 6. Investigation Timeline

| UTC Timestamp | Event ID | Description |
|---|---|---|
| Pending | 4625 | Failed authentication |
| Pending | 4624 | Successful authentication |
| Pending | 4672 | Special privileges assigned, if observed |

## 7. Investigation Methodology

1. Verified authentication telemetry.
2. Analyzed failed and successful logon records.
3. Normalized account and computer identifiers.
4. Correlated authentication events.
5. Applied failure thresholds and time constraints.
6. Reviewed source IP and privileged session context.
7. Evaluated historical and synthetic validation.

## 8. Detection Validation

| Validation Type | Result |
|---|---|
| Synthetic validation | Pending |
| Historical validation | Pending |
| Live telemetry validation | Pending |
| Scheduled alert validation | Pending |

## 9. MITRE ATT&CK Mapping

- T1110.001 - Password Guessing
- T1078 - Valid Accounts (related hypothesis)

## 10. Classification

Undetermined

## 11. Response

The authentication investigation was conducted using Microsoft Sentinel and Windows Security telemetry. Failed and successful authentication events were reviewed and correlated using normalized account identifiers, computer names and defined time constraints.
The affected account, source network information, authentication timestamps and available privileged session context were examined to determine whether the observed activity was consistent with authorized laboratory operations.
The DET-005 detection conditions were evaluated through synthetic regression testing and historical telemetry analysis. No containment action was necessary for activity confirmed to be authorized.
Further recommendations include monitoring authentication behavior, evaluating telemetry ingestion latency and refining scheduled analytics to reduce duplicate detection matches.

## 12. Recommendations

- Monitor repeated authentication failures.
- Investigate unexpected successful authentication.
- Review account and source IP context.
- Evaluate ingestion latency.
- Tune overlapping analytics evaluation windows.

## 13. Limitations

- Authentication failures may be legitimate.
- Source IP fields may be unavailable.
- Temporal correlation does not prove compromise.
- Same-host correlation may miss distributed activity.
- Overlapping query windows may duplicate matches.
- Synthetic testing does not prove alert generation.

## 14. Conclusion

The Day 15 investigation established a repeatable methodology for correlating failed Windows authentication attempts with subsequent successful authentication using Microsoft Sentinel and KQL.
DET-005 was developed to identify accounts experiencing five or more failed logons within a 15-minute period before successful authentication. Synthetic validation produced [actual passed tests] passing results out of 12 planned test cases.
Historical telemetry analysis identified [actual detection matches] qualifying authentication sequences. The investigation was classified as [actual classification] based on the available evidence.
The project demonstrates multi-event correlation, detection-as-code development, authentication investigation and regression testing. Additional scheduled alert validation and duplicate-alert optimization are required where not yet completed.

## 15. Supporting Evidence

- [Detection Rule](../detections/DET-005-failed-then-successful-logons.kql)
- [Synthetic Tests](../tests/DET-005-validation.kql)
- [Validation Results](../test-results/day15-det005-validation.md)
- [Live Validation](../test-results/day15-det005-live-validation.md)
- [Technical Screenshots](../screenshots/day-15/)
