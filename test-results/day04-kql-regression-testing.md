# Day 04 — KQL Regression Testing

Workspace: LAW-SOC (confirm resource group)
Host: SOC-DC01
Test date/time: [Enter UTC date/time]
Query revision: [Git commit or file revision]

| ID | Query | Expected result | Status | Actual result and screenshot |
|---|---|---|---|---|
| 01 | [day02-windows-security-events](../queries/day02-windows-security-events.kql) | Windows Security rows | Pass | |
| 02 | [day02-successful-logons](../queries/day02-successful-logons.kql) | 4624 logon rows | Pass | |
| 03 | [day02-failed-logons](../queries/day02-failed-logons.kql) | 4625 failure rows | Pass | |
| 04 | [day02-process-creation](../queries/day02-process-creation.kql) | 4688 process rows and command line |Pass | |
| 05 | [day02-privileged-logons](../queries/day02-privileged-logons.kql) | 4672 privilege rows | Pass | |
| 06 | [day02-account-management](../queries/day02-account-management.kql) | Account/group change rows when generated | Pass | |
| 07 | [day02-event-distribution](../queries/day02-event-distribution.kql) | Event ID counts or chart | Pass | |
| 08 | [day03-sysmon-telemetry](../queries/day03-sysmon-telemetry.kql) | Sysmon Operational rows | Pass | |
| 09 | [day03-sysmon-process-creation](../queries/day03-sysmon-process-creation.kql) | Event 1 image, command line, parent | Pass | |
| 10 | [day03-sysmon-network-connections](../queries/day03-sysmon-network-connections.kql) | Event 3 source and destination fields | Pass | |
| 11 | [day03-sysmon-file-creation](../queries/day03-sysmon-file-creation.kql) | Event 11 target filename | Pass | |
| 12 | [day03-sysmon-dns-monitoring](../queries/day03-sysmon-dns-monitoring.kql) | Event 22 query name and results | Pass | |
| 13 | [day03-powershell-monitoring](../queries/day03-powershell-monitoring.kql) | PowerShell process rows | Fail | |
| 14 | [day03-suspicious-powershell-preview](../queries/day03-suspicious-powershell-preview.kql) | Known test indicator matches; benign case does not | Fail | |
| 15 | [day03-sysmon-event-coverage](../queries/day03-sysmon-event-coverage.kql) | Counts by event type | Pass | |
| 16 | [day03-sysmon-event-distribution](../queries/day03-sysmon-event-distribution.kql) | Event ID chart | Pass | |

## Summary
Total queries: 16
Passed: [14]
No matching data: [2]
Errors: [0]
Pending: [0]

Record the time window for each query.
Manual query validation is separate from scheduled
analytics rule and incident validation.
