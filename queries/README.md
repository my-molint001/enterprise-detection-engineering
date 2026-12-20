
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
