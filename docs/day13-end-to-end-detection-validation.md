
# Day 13 - End-to-End Detection Validation

## 1. Project Information

| Attribute | Value |
|---|---|
| Author | Aziz Ahmed Kamara |
| Project | Enterprise Detection Engineering |
| Environment | Azure SOC Laboratory |
| Workspace | LAW-SOC |
| Endpoint | SOC-DC01 |
| Milestone | Week 2 Day 13 |
| Status | Pending verification |

## 2. Executive Summary

This milestone evaluates the end-to-end operation
of four Microsoft Sentinel scheduled analytics
rules using synthetic testing, historical
telemetry analysis, controlled endpoint activity,
alert verification and incident correlation.

## 3. Detection Inventory

| ID | Detection | MITRE ATT&CK | Severity |
|---|---|---|---|
| DET-001 | Repeated Failed Windows Logons | T1110.001 | Medium |
| DET-002 | Windows Password Spraying | T1110.003 | Medium |
| DET-003 | Suspicious PowerShell Execution | T1059.001 | Medium |
| DET-004 | Privileged Group Membership Changes | T1098.007 | High |

## 4. Validation Methodology

1. Verify endpoint and agent availability.
2. Measure telemetry ingestion latency.
3. Execute synthetic detection tests.
4. Review historical authentication telemetry.
5. Generate controlled PowerShell test events.
6. Verify local Sysmon event generation.
7. Verify centralized telemetry ingestion.
8. Validate scheduled alert generation.
9. Review analytics rule health.
10. Correlate security alerts with incidents.

## 5. Detection Validation Results

| Detection | Logic Validation | Live Telemetry | Scheduled Alert |
|---|---|---|---|
| DET-001 | Pending | Pending | Pending |
| DET-002 | Pending | Pending | Pending |
| DET-003 | Pending | Pending | Pending |
| DET-004 | Pending | Pending | Pending |

## 6. DET-003 Controlled Test

### Positive Control

Authorized PowerShell execution using the
WindowStyle Hidden argument.

Marker: DET-003-DAY13-POSITIVE-TEST

Expected result: Detection match.

Actual result: Pending.

### Negative Control

Normal PowerShell execution without the
monitored suspicious arguments.

Marker: DET-003-DAY13-NEGATIVE-TEST

Expected result: No detection match.

Actual result: Pending.

## 7. Ingestion Performance

| Source | Day 12 P95 | Day 13 P95 |
|---|---|---|
| Windows Security | 391 seconds | Pending |
| Sysmon | 217 seconds | Pending |

Windows Security ingestion latency exceeded
the five-minute reference threshold on Day 12.

Additional measurement and detection-window
tuning are required.

## 8. Detection Performance

| Metric | Actual Result |
|---|---|
| Event generation time | Pending |
| Event ingestion time | Pending |
| Alert generation time | Pending |
| Event-to-ingestion latency | Pending |
| Event-to-alert latency | Pending |
| Unique alerts observed | Pending |
| Incident number | Pending |
| Analytics health status | Pending |

## 9. Findings

- Synthetic validation findings: Pending.
- Live telemetry findings: Pending.
- Scheduled alert findings: Pending.
- Incident correlation findings: Pending.
- Ingestion latency findings: Pending.

## 10. Recommendations

- Review late-arriving Windows Security events.
- Evaluate ingestion-aware detection windows.
- Preserve original behavioral thresholds.
- Review overlapping windows for duplicate alerts.
- Improve detection coverage through regression tests.
- Maintain version-controlled detection artifacts.

## 11. Limitations

- Synthetic tests do not prove scheduled execution.
- Historical alerts require correlation with test evidence.
- Historical fixed-bin queries may differ from rolling windows.
- Live privileged positive testing was not performed today.
- Laboratory results do not establish production effectiveness.
- A single test does not establish average detection latency.

## 12. Validation Evidence

- [Phase 1 Validation Report](../test-results/phase-1-validation.md)
- [DET-003 End-to-End Query](../queries/det003-end-to-end-validation.kql)
- [Security Alert Validation](../queries/sentinel-alert-validation.kql)
- [Analytics Health Query](../queries/sentinel-analytics-rule-health.kql)
- [Technical Screenshots](../screenshots/day-13/)

## 13. Next Milestone

Day 14 - Security Incident Investigation,
Classification and Week 2 Portfolio Validation.

## 14. References

- https://learn.microsoft.com/en-us/azure/sentinel/scheduled-rules-overview
- https://learn.microsoft.com/en-us/azure/sentinel/ingestion-delay
- https://attack.mitre.org/
