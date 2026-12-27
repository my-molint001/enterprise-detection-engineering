# Day 05 — KQL Validation Report

Workspace: LAW-SOC
Endpoint: SOC-DC01
Validation date/time: [Actual UTC date]

| Query | Existing evidence | Status |
|---|---|---|
| 01-security-events | SecurityEvent rows (02) | Observed |
| 02-successful-logons | Successful RDP logons (03) | Observed, scoped sample |
| 03-failed-logons | Local PowerShell only (04) | Cloud validation pending |
| 04-event-counts | Event counts (05) | Observed |
| 05-sysmon-processes | Local PowerShell only (06) | Cloud validation pending |
| 06-privileged-logons | Privileged logon rows (07) | Observed |
| 07-account-creation | Account creation rows (08) | Observed |
| 08-process-creation | Process results masked (09) | Partial |
| 09-powershell-monitoring | Query editor (10) | Pending |
| 10-agent-health | Agent health output (12) | Observed |
| day05-powershell-classification | Query editor (11) | Pending |
| day05-unique-accounts | Unique accounts (13) | Observed |
| day05-top-processes | Process counts (14) | Observed |
| day05-authentication-trends | Incorrect Y-axis (15) | Correction pending |
| day05-kql-variables | No matching records (16) | Positive evidence pending |
| day05-powershell-investigation | No matching records (17) | Pending marker validation |
| day05-authentication-investigation | Authentication rows (18) | Correlation pending |
| day05-powershell-network-investigation | No matching records (19) | Same-GUID pivot pending |

## Evidence
- [Query library](../queries/)
- [Day 05 screenshots](../screenshots/day-05/)
- [PowerShell investigation](../incident-reports/LAB-INV-005-powershell-investigation.md)

## Conclusion
Eight queries have historical result evidence. Additional
query execution, chart correction and controlled marker
validation are required before reporting an overall pass.
