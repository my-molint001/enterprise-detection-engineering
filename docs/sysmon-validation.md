# Sysmon Installation and Endpoint Telemetry Validation

**Author:** Aziz Ahmed Kamara

**Project:** Enterprise Detection Engineering

**Phase:** Week 1 — Day 3

## 1. Objective

Implement Microsoft Sysmon on an Azure-hosted Windows Server to establish detailed endpoint telemetry for detection engineering, threat hunting and incident investigation.

## 2. Laboratory Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Host | SOC-DC01 |
| Operating System | Windows Server 2025 |
| Endpoint Monitoring | Microsoft Sysmon |
| SIEM | Microsoft Sentinel |
| Workspace | LAW-SOC |
| Query Language | KQL |

## 3. Implementation

- Download Microsoft Sysmon from the official Sysinternals website.
- Verify the Microsoft digital signature.
- Install the Sysmon service and driver.
- Implement a custom XML configuration.
- Configure process, network, file and DNS monitoring.
- Generate controlled laboratory activity.
- Validate events using PowerShell and Windows Event Viewer.

## 4. Sysmon Event Coverage

Validation period: December 20, 2026, 17:34:23
through December 21, 2026, 17:34:23
(VM local time; timezone not recorded).

| Event ID | Description | Count | Status |
|---|---|---:|---|
| 1 | Process Creation | 328 | Observed |
| 3 | Network Connection | 1332 | Observed |
| 4 | Service State Change | 5 | Observed |
| 11 | File Creation | 5 | Observed |
| 16 | Configuration Change | 4 | Observed |
| 22 | DNS Query | 60 | Observed |

**Result:** 6/6 event types observed locally.
Zero query errors were reported.

Counts are taken from the original validation screenshot.
Event descriptions have been corrected by Event ID.

[Original validation screenshot](../screenshots/day-03/14-sysmon-csv-validation-report.png.png)

Local coverage does not independently establish
centralized Sentinel ingestion or detection effectiveness.

## 5. Configuration

[Sysmon XML Configuration](../config/sysmon-config.xml)

## 6. Automated Validation

[PowerShell Validation Script](../scripts/validate-sysmon-events.ps1)

[CSV Validation Results](../test-results/day03-sysmon-coverage.csv)

## 7. KQL Query Library

- [Sysmon Telemetry](../queries/day03-sysmon-telemetry.kql)
- [Process Creation](../queries/day03-sysmon-process-creation.kql)
- [Network Connections](../queries/day03-sysmon-network-connections.kql)
- [File Creation](../queries/day03-sysmon-file-creation.kql)
- [DNS Monitoring](../queries/day03-sysmon-dns-monitoring.kql)
- [PowerShell Monitoring](../queries/day03-powershell-monitoring.kql)
- [Suspicious PowerShell Preview](../queries/day03-suspicious-powershell-preview.kql)
- [Event Coverage](../queries/day03-sysmon-event-coverage.kql)
- [Event Distribution](../queries/day03-sysmon-event-distribution.kql)

## 8. MITRE ATT&CK Alignment

| Monitoring Use Case | Technique |
|---|---|
| PowerShell execution | T1059.001 |
| Windows Command Shell | T1059.003 |
| System information discovery | T1082 |
| System owner or user discovery | T1033 |
| DNS-based application layer communication | T1071.004 |

These mappings describe potential detection use cases. Individual Sysmon events do not independently establish malicious activity.

## 9. Technical Evidence

[Day 03 Sysmon Validation Screenshots](../screenshots/day-03/)

## 10. Limitations

- This configuration is intended for laboratory use.
- Broad event collection may increase storage and ingestion costs.
- File creation monitoring is restricted to the laboratory folder.
- Local event validation does not prove centralized SIEM ingestion.
- KQL queries require validation against the actual Log Analytics schema.

## 11. Next Steps

Configure Azure Monitor Agent and Data Collection Rules to forward Windows Security and Sysmon telemetry to LAW-SOC.

## References

- Microsoft Sysmon: https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon
- MITRE ATT&CK: https://attack.mitre.org/
