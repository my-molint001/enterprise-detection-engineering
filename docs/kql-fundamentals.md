
# Day 05 - KQL Fundamentals and Security Analysis

## Objective

Develop practical KQL skills for analyzing Windows
Security Events and Sysmon endpoint telemetry in
Microsoft Sentinel.

## Environment

- Microsoft Azure
- Windows Server 2025
- SOC-DC01
- Azure Monitor Agent
- LAW-SOC
- Microsoft Sentinel

## Data Sources

| Table | Purpose |
|---|---|
| SecurityEvent | Windows Security auditing |
| Event | Sysmon endpoint telemetry |
| Heartbeat | Agent connectivity monitoring |

## KQL Operators

- where
- project
- take
- order by
- count
- summarize
- extend
- distinct
- extract
- bin
- let
- render

## Core Security Monitoring Queries

| Query | Security Use Case |
|---|---|
| 01-security-events | General monitoring |
| 02-successful-logons | Authentication monitoring |
| 03-failed-logons | Authentication failure analysis |
| 04-event-counts | Telemetry coverage |
| 05-sysmon-processes | Endpoint monitoring |
| 06-privileged-logons | Privileged activity |
| 07-account-creation | Account monitoring |
| 08-process-creation | Process execution |
| 09-powershell-monitoring | PowerShell analysis |
| 10-agent-health | Agent connectivity |

## Detection Engineering Relevance

| Detection ID | Detection Name | Required Telemetry |
|---|---|---|
| DET-001 | Brute Force | Event 4625 |
| DET-002 | Password Spray | Event 4625 |
| DET-003 | Suspicious PowerShell | Sysmon Event 1 |
| DET-004 | Privileged Group Change | Events 4728, 4732, 4756 |

## Practical Investigation

[PowerShell Investigation Report](../incident-reports/LAB-INV-005-powershell-investigation.md)

## Validation Results

## Validation Results

- 18 KQL monitoring and investigation queries published.
- Historical result evidence available for multiple queries.
- Authentication chart and controlled PowerShell
  investigation require individual validation.
- [Detailed KQL validation results](../test-results/day05-kql-validation.md)

## Technical Evidence

[Day 05 Screenshots](../screenshots/day-05/)

## Query Library

[All KQL Queries](../queries/)

## Limitations

Monitoring queries are not automatically production-ready
detection rules. Detection effectiveness requires
positive and negative testing, threshold tuning,
appropriate scheduling and incident validation.

## Next Steps

Develop authentication baselines and brute force
detection prototypes during Day 06.

## References

- https://learn.microsoft.com/en-us/kusto/query/
- https://learn.microsoft.com/en-us/azure/azure-monitor/logs/
- https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon
- https://attack.mitre.org/techniques/T1059/001/
