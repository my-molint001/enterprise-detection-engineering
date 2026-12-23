
# KQL Security Monitoring Query Library

## Day 02 - Windows Security Auditing

These queries support Windows security monitoring,
authentication analysis, process monitoring and
account management investigations.

| Query | Purpose |
|---|---|
| [Windows Security Events](day02-windows-security-events.kql) | General security monitoring |
| [Successful Logons](day02-successful-logons.kql) | Event ID 4624 |
| [Failed Logons](day02-failed-logons.kql) | Event ID 4625 |
| [Process Creation](day02-process-creation.kql) | Event ID 4688 |
| [Privileged Logons](day02-privileged-logons.kql) | Event ID 4672 |
| [Account Management](day02-account-management.kql) | Account and group changes |
| [Event Distribution](day02-event-distribution.kql) | Telemetry visualization |

## Environment

- Microsoft Azure
- Windows Server 2025
- SOC-DC01
- LAW-SOC
- Microsoft Sentinel

## Validation Status

- Query development: Completed
- Local Windows auditing: Pending verification
- Centralized ingestion: Pending Day 4
- KQL execution testing: Pending Day 4

## Detection Engineering Relevance

These queries establish the foundation for:

- DET-001: Brute Force Detection
- DET-002: Password Spray Detection
- DET-003: Suspicious PowerShell Investigation
- DET-004: Privileged Group Membership Changes


## Day 04 - Centralized Security Telemetry

### Agent Health

- [Heartbeat Validation](day04-heartbeat-validation.kql)
- [Agent Health Monitoring](day04-agent-health.kql)

### Windows Security Events

- [Security Event Ingestion](day04-security-event-ingestion.kql)
- [Security Event Coverage](day04-security-event-coverage.kql)
- [Successful Logons](day04-successful-logon-validation.kql)
- [Failed Logons](day04-failed-logon-validation.kql)
- [Windows Process Creation](day04-windows-process-validation.kql)

### Sysmon Monitoring

- [Sysmon Ingestion](day04-sysmon-ingestion.kql)
- [Sysmon Coverage](day04-sysmon-event-coverage.kql)
- [Sysmon Process Validation](day04-sysmon-process-validation.kql)
- [Live PowerShell Validation](day04-live-powershell-validation.kql)

### Multi-Source Telemetry

- [Unified Security Telemetry](day04-unified-security-telemetry.kql)
- [Telemetry Volume](day04-telemetry-volume.kql)
- [Telemetry Trends](day04-telemetry-trends.kql)

### Performance and Cost

- [Ingestion Latency](day04-ingestion-latency.kql)
- [Billable Data Volume](day04-billable-data-volume.kql)

### Validation Reports

- [KQL Regression Testing](../test-results/day04-kql-regression-testing.md)
- [Ingestion Performance](../test-results/day04-ingestion-performance.md)

