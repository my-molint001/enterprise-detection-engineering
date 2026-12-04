
# KQL Security Analytics Query Library

## Overview

This directory contains Kusto Query Language
(KQL) queries developed for Windows Security
event analysis, Sysmon process monitoring,
authentication investigations and agent health
monitoring in Microsoft Sentinel.

## Technologies

- Microsoft Sentinel
- Azure Log Analytics
- Windows Security Event Logs
- Sysmon
- Kusto Query Language

## Query Inventory

| ID | Query | Purpose |
|---|---|---|
| 01 | [Security Events](01-security-events.kql) | General security analysis |
| 02 | [Successful Logons](02-successful-logons.kql) | Authentication monitoring |
| 03 | [Failed Logons](03-failed-logons.kql) | Authentication failure analysis |
| 04 | [Event Counts](04-event-counts.kql) | Event frequency analysis |
| 05 | [Sysmon Processes](05-sysmon-processes.kql) | Endpoint process analysis |
| 06 | [Privileged Logons](06-privileged-logons.kql) | Privileged session monitoring |
| 07 | [Account Creation](07-account-creation.kql) | Identity monitoring |
| 08 | [Process Creation](08-process-creation.kql) | Windows process monitoring |
| 09 | [PowerShell Monitoring](09-powershell-monitoring.kql) | Script execution analysis |
| 10 | [Agent Health](10-agent-health.kql) | Telemetry health monitoring |

## Deliverables

- [Screenshot Evidence](../screenshots/kql-fundamentals/)
- [Telemetry Documentation](../docs/telemetry-checkpoint.md)

## Validation Status

- [x] SecurityEvent queries validated
- [x] Sysmon queries validated
- [x] Heartbeat query validated
- [x] Authentication events analyzed
- [x] Process creation events analyzed
- [x] Privileged logons analyzed
- [x] Account creation events analyzed
- [x] Ten KQL queries published
- [x] Screenshots sanitized and published

## Skills Demonstrated Upon Completion

- KQL query development
- Security event filtering
- Data aggregation
- Authentication analysis
- Endpoint telemetry analysis
- Security monitoring
- Threat hunting fundamentals

---

**Project:** Enterprise Detection Engineering Lab

**Phase:** Week 1 - Day 5

**Validation Status:** In Progress
