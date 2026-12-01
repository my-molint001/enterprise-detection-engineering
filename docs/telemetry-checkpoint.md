# Centralized Security Log Ingestion

## 1. Project Objective

Configure and validate centralized ingestion of Windows Security and Sysmon telemetry into Azure Log Analytics for Microsoft Sentinel detection engineering.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Virtual Machine | SOC-DC01 |
| Operating System | Windows Server 2025 |
| Collection Agent | Azure Monitor Agent |
| Log Analytics Workspace | LAW-SOC |
| SIEM | Microsoft Sentinel |
| Sysmon DCR | DCR-Sysmon-Windows |
| Security DCR | DCR-Security-Windows |

## 3. Architecture

```mermaid
flowchart TD
    A[Windows Server] --> B[Windows Security Logs]
    A --> C[Sysmon Operational Logs]
    B --> D[Azure Monitor Agent]
    C --> D
    E[Security DCR] -. Configures .-> D
    F[Sysmon DCR] -. Configures .-> D
    D --> G[Log Analytics Workspace]
    G --> H[SecurityEvent Table]
    G --> I[Event Table]
    G --> J[Heartbeat Table]
    H --> K[Microsoft Sentinel]
    I --> K
```

## 4. Data Collection Rules

### DCR-Sysmon-Windows

- Platform: Windows
- Associated resource: SOC-DC01
- Data source: Windows Event Logs
- Event channel: Microsoft-Windows-Sysmon/Operational
- Destination: LAW-SOC
- Destination table: Event
- Configuration status: Pending validation

### DCR-Security-Windows

- Connector: Windows Security Events via AMA
- Associated resource: SOC-DC01
- Event channel: Security
- Destination: LAW-SOC
- Destination table: SecurityEvent
- Configuration status: Pending validation

## 5. Ingestion Validation

| Test ID | Test | Expected Result | Actual Result | Status |
|---|---|---|---|---|
| ING-001 | AMA installation | Provisioning succeeded | Pending | Not tested |
| ING-002 | Sysmon DCR association | VM associated | Pending | Not tested |
| ING-003 | Security DCR association | VM associated | Pending | Not tested |
| ING-004 | Heartbeat validation | Recent heartbeat | Pending | Not tested |
| ING-005 | Sysmon ingestion | Sysmon events received | Pending | Not tested |
| ING-006 | Security ingestion | Security events received | Pending | Not tested |
| ING-007 | Successful logon analysis | Event 4624 available | Pending | Not tested |
| ING-008 | Failed logon analysis | Event 4625 available | Pending | Not tested |
| ING-009 | Live process test | Notepad event received | Pending | Not tested |
| ING-010 | Ingestion latency | Metrics calculated | Pending | Not tested |

## 6. KQL Validation Queries

### Agent Heartbeat

```kusto
Heartbeat
| where TimeGenerated > ago(24h)
| summarize LastSeen = max(TimeGenerated),
    TotalHeartbeats = count()
    by Computer
```

### Sysmon Event Ingestion

```kusto
Event
| where TimeGenerated > ago(24h)
| where EventLog == "Microsoft-Windows-Sysmon/Operational"
| summarize TotalEvents = count()
    by Computer, EventID
```

### Windows Security Ingestion

```kusto
SecurityEvent
| where TimeGenerated > ago(24h)
| summarize TotalEvents = count()
    by Computer, EventID
```

## 7. Performance Metrics

| Metric | Observed Result |
|---|---|
| Validated log sources | Pending |
| Total Sysmon events | Pending |
| Total Security events | Pending |
| Average ingestion latency | Pending |
| P95 ingestion latency | Pending |
| Maximum ingestion latency | Pending |
| Validation test pass rate | Pending |

## 8. Troubleshooting Record

| Issue | Root Cause | Resolution | Status |
|---|---|---|---|
| Pending | Pending | Pending | Pending |

## 9. Screenshot Evidence

Sanitized evidence will be stored in:

`../screenshots/ingestion-validation/`

All screenshots must be reviewed for sensitive information before publication.


## Screenshot Evidence

The following screenshots document centralized
security telemetry ingestion and validation.

### Azure Monitor Agent Installation

![AMA Installation](../screenshots/ingestion-validation/03-azure-monitor-agent.png)

### Sysmon Data Collection Rule

![Sysmon DCR](../screenshots/ingestion-validation/04-sysmon-dcr-overview.png)

### Windows Security Events Connector

![Security Connector](../screenshots/ingestion-validation/07-windows-security-connector.png)

### Agent Heartbeat Validation

![Heartbeat Validation](../screenshots/ingestion-validation/08-heartbeat-validation.png)

### Sysmon Ingestion Validation

![Sysmon Ingestion](../screenshots/ingestion-validation/09-sysmon-ingestion.png)

### Windows Security Event Ingestion

![Security Event Ingestion](../screenshots/ingestion-validation/10-security-event-ingestion.png)

### Live Process Validation

![Live Process Validation](../screenshots/ingestion-validation/13-live-process-validation.png)

### Ingestion Latency Measurement

![Ingestion Latency](../screenshots/ingestion-validation/14-ingestion-latency.png)

### Complete Evidence Directory

[View all sanitized screenshot evidence](../screenshots/ingestion-validation/)


## 10. Security and Cost Considerations

- Use managed identities for agent authentication.
- Restrict unnecessary network exposure.
- Collect only relevant security telemetry.
- Avoid duplicate event collection.
- Review Azure ingestion and storage costs.
- Redact sensitive identifiers from public evidence.

## 11. Conclusion

Centralized telemetry ingestion will be considered operational after successful verification of agent connectivity, Sysmon event collection, Windows Security event collection and live process telemetry.

This pipeline provides the foundation for KQL detection development, analytics rules and security incident investigations.

## 12. References

- [Azure Monitor Agent](https://learn.microsoft.com/en-us/azure/azure-monitor/agents/azure-monitor-agent-overview)
- [Windows Event Collection](https://learn.microsoft.com/en-us/azure/azure-monitor/vm/data-collection-windows-events)
- [Microsoft Sentinel Windows Connectors](https://learn.microsoft.com/en-us/azure/sentinel/connect-services-windows-based)

---

**Project:** Enterprise Detection Engineering Lab

**Phase:** Week 1 — Day 4

**Validation Status:** Pending
