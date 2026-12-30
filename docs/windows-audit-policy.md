# Windows Advanced Audit Policy Configuration

**Author:** Aziz Ahmed Kamara

**Project:** Enterprise Detection Engineering

**Phase:** Week 1 — Day 2

## 1. Objective

Configure Windows security auditing to establish the endpoint telemetry required for centralized SIEM monitoring, detection engineering and incident investigation.

## 2. Laboratory Environment

| Component | Configuration |
|---|---|
| Platform | Microsoft Azure |
| Hostname | SOC-DC01 |
| Operating System | Windows Server 2025 |
| SIEM | Microsoft Sentinel |
| Workspace | LAW-SOC |
| Primary Log | Windows Security |

## 3. Audit Policy Configuration

| Audit Policy | Configuration |
|---|---|
| Logon | Success and Failure |
| Logoff | Success |
| Special Logon | Success |
| Credential Validation | Success and Failure |
| User Account Management | Success and Failure |
| Security Group Management | Success and Failure |
| Process Creation | Success |
| Audit Policy Change | Success and Failure |
| Security State Change | Success |
| Other Object Access Events | Success |

## 4. Process Command-Line Auditing

Process creation auditing is configured to include command-line arguments in Windows Security Event ID 4688.
This provides additional visibility into process execution and supports future endpoint detection engineering.

## 5. Implementation Scripts

- [Windows Audit Policy Configuration](../scripts/configure-windows-auditing.ps1)
- [Windows Security Event Validation](../scripts/validate-windows-security-events.ps1)

## 6. Validation Methodology

Controlled laboratory activities are used to validate successful authentication, failed authentication, process execution, account creation and nonprivileged group membership changes.
No unauthorized systems or production accounts are used.

## 7. Validation Results

| Event ID | Description | Result |
|---|---|---|
| 4624 | Successful logon | Observed |
| 4625 | Failed logon | Observed |
| 4672 | Special privileges |Observed |
| 4688 | Process creation |Observed |
| 4720 | Account creation | Observed |
| 4726 | Account deletion | Observed |
| 4698 | Scheduled task created | Observed |
| 4719 | Audit policy change | Observed |
| 4728 | Global group addition | Observed |
| 4740 | Account lockout | Not observed |
| 4756 | Universal group addition | Not observed |
| 4732 | Local group addition | Observed |
| 1102 | Security log cleared | Not observed |

## 8. Detection Engineering Relevance

- DET-001: Repeated failed Windows logons.
- DET-002: Windows password spraying.
- DET-003: Suspicious PowerShell execution using Sysmon telemetry.
- DET-004: Privileged group membership changes.

## 9. Security Considerations

Command-line auditing may capture sensitive information. Laboratory evidence must be sanitized before publication.

## 10. Evidence

[Day 2 Windows Auditing Screenshots](../screenshots/day-02/)

## 11. Next Steps

Install Sysmon, validate endpoint telemetry and configure centralized ingestion through Azure Monitor Agent and Data Collection Rules.
