# Centralized Security Telemetry Ingestion and Validation

**Author:** Aziz Ahmed Kamara

**Project:** Enterprise Detection Engineering

**Phase:** Week 1 — Day 4

## 1. Executive Summary

This project phase establishes a centralized security telemetry pipeline using Azure Monitor Agent, Data Collection Rules, Log Analytics and Microsoft Sentinel. The implementation is designed to support endpoint monitoring, detection engineering, threat hunting and incident investigation.

## 2. Objectives

- Deploy Azure Monitor Agent.
- Configure Windows Security Event collection.
- Configure Sysmon event collection.
- Establish centralized security telemetry.
- Validate KQL query functionality.
- Measure ingestion performance and billable data volume.

## 3. Laboratory Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Resource Group | RG-SOC-LAB |
| Virtual Machine | SOC-DC01 |
| Operating System | Windows Server 2025 |
| Collection Agent | Azure Monitor Agent |
| Log Analytics Workspace | LAW-SOC |
| SIEM | Microsoft Sentinel |

## 4. Data Collection Architecture

Windows Security Events and Sysmon Operational logs are collected using Azure Monitor Agent and separate Data Collection Rules.

Windows Security Events are delivered to the SecurityEvent table, while Sysmon events are delivered to the Event table.

Agent connectivity is monitored using the Heartbeat table.

## 5. Data Collection Rules

- [Windows Security DCR](../config/dcr-security-windows.md)
- [Sysmon DCR](../config/dcr-sysmon-windows.md)

## 6. Validation Results

| Validation test | Captured result | Evidence |
|---|---|---|
| AMA deployment | Extension folder shown; verify provisioning | [03](../screenshots/day-04/03-azure-monitor-agent-installed.png.png) |
| Security DCR association | Creation/configuration captured; verify saved association | [05](../screenshots/day-04/05-security-dcr-resource-association.png) |
| Sysmon DCR association | VM selected; verify saved association | [08](../screenshots/day-04/08-sysmon-dcr-resource-association.png) |
| Heartbeat ingestion | 117 heartbeat rows; last seen 1 minute before capture | [14](../screenshots/day-04/14-heartbeat-validation.png) |
| Windows Security ingestion | Event 4688 observed | [16](../screenshots/day-04/16-security-event-ingestion.png) |
| Successful logon | Event 4624 observed | [18](../screenshots/day-04/18-successful-logon-validation.png) |
| Failed logon | Failure rows visible; verify full Event ID filter | [19](../screenshots/day-04/19-failed-logon-validation.png) |
| Windows process creation | Rows visible; command-line fields masked | [20](../screenshots/day-04/20-windows-process-validation.png) |
| Sysmon ingestion | Event ID 3 observed | [21](../screenshots/day-04/21-sysmon-event-ingestion.png) |
| Sysmon process creation | 835 Event ID 1 records | [22](../screenshots/day-04/22-sysmon-event-coverage.png) |
| Sysmon process field extraction | Rows shown; parsed fields need visible evidence | [23](../screenshots/day-04/23-sysmon-process-field-extraction.png) |
| Normal PowerShell test | Result evidence pending | [24](../screenshots/day-04/24-live-powershell-validation.png) |
| Hidden PowerShell test | Result evidence pending | [24](../screenshots/day-04/24-live-powershell-validation.png) |
| Sysmon file creation | Verify Day 4 Event 11 results | Pending |
| Sysmon DNS query | Verify Day 4 Event 22 results | Pending |
| Unified telemetry | Windows and Sysmon rows shown | [25](../screenshots/day-04/25-unified-security-telemetry.png) |

These are historical captures, not a live health check.
Controlled marker validation and exact query revision
must be recorded separately.

## 7. Performance Measurements

| Metric | Windows Security | Sysmon |
|---|---|---|
| Total events | Measured | Measured |
| Average ingestion latency | Measured | Measured |
| P95 ingestion latency | Measured | Measured |
| Maximum ingestion latency | Measured | Measured |
| Billable data volume | Measured | Measured |

## 8. KQL Query Library

[Centralized Security Monitoring Queries](../queries/)

[KQL Regression Testing Results](../test-results/day04-kql-regression-testing.md)

[Ingestion Performance Report](../test-results/day04-ingestion-performance.md)

## 9. Technical Evidence

[Day 04 Screenshots](../screenshots/day-04/)

## 10. Detection Engineering Relevance

| Detection | Required Data Source |
|---|---|
| DET-001 Brute Force | SecurityEvent 4625 |
| DET-002 Password Spray | SecurityEvent 4625 |
| DET-003 Suspicious PowerShell | Sysmon Event 1 |
| DET-004 Privileged Group Change | SecurityEvent 4728, 4732, 4756 |

## 11. Security and Cost Considerations

- Managed identity authentication
- Restricted virtual machine access
- Targeted Windows Security Event collection
- Duplicate ingestion avoidance
- Telemetry volume monitoring
- Azure budget alerts
- Sanitization of public portfolio evidence

## 12. Limitations

The presence of centralized telemetry does not independently establish detection effectiveness. Analytics rules must be tested against controlled positive and negative test cases.

The laboratory configuration is not intended to represent a production-scale deployment.

## 13. Next Steps

Develop advanced KQL monitoring and authentication analysis queries, establish security telemetry baselines, and implement MITRE ATT&CK-aligned detection rules.

## References

- https://learn.microsoft.com/en-us/azure/azure-monitor/agents/data-collection-windows-events
- https://learn.microsoft.com/azure/sentinel/connect-services-windows-based
- https://learn.microsoft.com/en-us/azure/azure-monitor/agents/data-collection-rule-azure-monitor-agent
