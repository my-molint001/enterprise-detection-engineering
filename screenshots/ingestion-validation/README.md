
# Centralized Log Ingestion — Screenshot Evidence

## Overview

This directory contains sanitized screenshot
evidence for Day 4 of the Enterprise Detection
Engineering Lab.

The objective is to demonstrate the configuration
and validation of centralized Windows Security
and Sysmon telemetry ingestion into Microsoft
Sentinel using Azure Monitor Agent and Azure
Log Analytics.

## Technologies

- Microsoft Azure
- Microsoft Sentinel
- Azure Log Analytics
- Azure Monitor Agent (AMA)
- Data Collection Rules (DCR)
- Windows Server 2025
- Sysmon
- Kusto Query Language (KQL)

## Evidence Inventory

| ID | Evidence | Filename | Status |
|---|---|---|---|
| 01 | Log Analytics workspace | 01-log-analytics-workspace.png | Pending |
| 02 | Sentinel workspace | 02-sentinel-workspace.png | Pending |
| 03 | Azure Monitor Agent | 03-azure-monitor-agent.png | Pending |
| 04 | Sysmon DCR overview | 04-sysmon-dcr-overview.png | Pending |
| 05 | Sysmon DCR data source | 05-sysmon-dcr-data-source.png | Pending |
| 06 | DCR resource association | 06-sysmon-dcr-resource-association.png | Pending |
| 07 | Windows Security connector | 07-windows-security-connector.png | Pending |
| 08 | Heartbeat validation | 08-heartbeat-validation.png | Pending |
| 09 | Sysmon ingestion | 09-sysmon-ingestion.png | Pending |
| 10 | Security event ingestion | 10-security-event-ingestion.png | Pending |
| 11 | Successful logon analysis | 11-successful-logon-query.png | Pending |
| 12 | Failed logon analysis | 12-failed-logon-query.png | Pending |
| 13 | Live process validation | 13-live-process-validation.png | Pending |
| 14 | Ingestion latency | 14-ingestion-latency.png | Pending |

## Validation Objectives

- [ ] Log Analytics workspace verified
- [ ] Microsoft Sentinel workspace verified
- [ ] Azure Monitor Agent installation verified
- [ ] Sysmon Data Collection Rule configured
- [ ] Windows Security connector configured
- [ ] DCR resource associations verified
- [ ] Agent heartbeat validated
- [ ] Sysmon telemetry ingestion validated
- [ ] Windows Security telemetry validated
- [ ] Successful logon events validated
- [ ] Failed logon events validated
- [ ] Live process telemetry validated
- [ ] Ingestion latency measured
- [ ] Screenshot evidence sanitized and published

## Evidence Sanitization

All published screenshots must be reviewed
to ensure that sensitive information is removed.

Sensitive information includes:

- Azure subscription IDs
- Tenant IDs
- Workspace IDs
- Access keys and authentication tokens
- Personal account information
- Sensitive IP addresses
- Sensitive resource identifiers

Only sanitized evidence is published in this
repository.

## Related Documentation

- [Centralized Telemetry Validation](../../docs/telemetry-checkpoint.md)
- [Windows Security Event Analysis](../../docs/windows-event-ids.md)
- [SIEM Architecture](../../architecture/siem-architecture.md)
- [Main Project README](../../README.md)

## Skills Demonstrated Upon Completion

- Centralized security log ingestion
- Azure Monitor Agent configuration
- Data Collection Rule management
- Microsoft Sentinel integration
- KQL telemetry validation
- Security monitoring troubleshooting
- Ingestion performance measurement
- Security evidence documentation

---

**Project:** Enterprise Detection Engineering Lab

**Phase:** Week 1 - Day 4

**Validation Status:** In Progress
