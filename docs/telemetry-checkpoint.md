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

| Validation Test | Result |
|---|---|
| Azure Monitor Agent deployment | Completed |
| Security DCR association | Completed |
| Sysmon DCR association | Completed |
| Heartbeat ingestion | Completed |
| Windows Security ingestion | Completed |
| Sysmon ingestion | Completed |
| Successful logon telemetry | Completed |
| Failed logon telemetry | Completed |
| Windows process creation | Completed |
| Sysmon process creation | Completed |
| Normal PowerShell test | Completed |
| Hidden PowerShell test | Completed |
| Sysmon network telemetry | Completed |
| Sysmon file telemetry | Completed |
| Sysmon DNS telemetry | Completed |

Replace each Pending status with the actual verified result.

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
