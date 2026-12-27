# Day 02 — Windows Security Auditing Validation Report

## 1. Project Information

| Attribute | Details |
|---|---|
| Project | Enterprise Detection Engineering |
| Analyst | Aziz Ahmed Kamara |
| Host | SOC-DC01 |
| Operating System | Windows Server 2025 |
| Platform | Microsoft Azure |
| Log Source | Windows Security Event Log |
| Validation Method | PowerShell and Event Viewer |

## 2. Objective

Validate Windows advanced security auditing and confirm
that authentication, process creation, account management
and security policy activities generate local security events.

## 3. Validation Window

- Start: December 19, 2026, 17:32:18
- End: December 20, 2026, 17:32:18
- Time basis: VM local time, Eastern Standard Time
- Duration: 24 hours

## 4. Validation Results

| Event ID | Description | Event Count | Status |
|---|---|---:|---|
| 4624 | Successful Logon | 273 | Observed |
| 4625 | Failed Logon | 11 | Observed |
| 4672 | Special Privileges Assigned | 265 | Observed |
| 4688 | Process Creation | 1651 | Observed |
| 4698 | Scheduled Task Created | 5 | Observed |
| 4719 | Audit Policy Change | 2 | Observed |
| 4720 | User Account Created | 1 | Observed |
| 4726 | User Account Deleted | 1 | Observed |
| 4728 | Global Group Addition | 1 | Observed |
| 4732 | Local Group Addition | 1 | Observed |
| 4740 | Account Lockout | 0 | Not Observed |
| 4756 | Universal Group Addition | 0 | Not Observed |
| 1102 | Security Log Cleared | 0 | Not Observed |

## 5. Validation Summary

| Metric | Result |
|---|---:|
| Event types assessed | 13 |
| Event types observed | 10 |
| Event types not observed | 3 |
| Reported query errors | 0 |
| Observed event-type coverage | 76.92% |

The counts were transcribed from the original Day 2
PowerShell validation screenshot. Event descriptions
have been corrected according to their event IDs.

## 6. Security Findings

- Successful and failed authentication events were observed.
- Process creation and privileged logon events were observed.
- Account creation, deletion and group membership changes
  were observed.
- Account lockout, universal group addition and security
  log clearing were not observed during the sample.

The absence of an event does not independently establish
an auditing or collection failure.

## 7. Detection Engineering Relevance

| Detection | Required telemetry |
|---|---|
| DET-001 — Brute Force | Event ID 4625 |
| DET-002 — Password Spray | Event ID 4625 |
| DET-003 — Suspicious PowerShell | Sysmon Event 1; Windows 4688 as supplementary telemetry |
| DET-004 — Privileged Group Changes | Event IDs 4728, 4732, 4756 |

## 8. Technical Evidence

- [Audit Policy Configuration](../screenshots/day-02/04-audit-policy-after-configuration.png)
- [Command-Line Auditing](../screenshots/day-02/05-process-commandline-auditing.png)
- [Successful Logon](../screenshots/day-02/06-event-4624-successful-logon.png)
- [Failed Logon](../screenshots/day-02/07-event-4625-failed-logon.png)
- [Process Creation](../screenshots/day-02/08-event-4688-process-creation.png)
- [Special Privileges](../screenshots/day-02/09-event-4672-special-privileges.png)
- [Account Creation](../screenshots/day-02/10-event-4720-account-creation.png)
- [Group Membership](../screenshots/day-02/11-event-4732-group-membership.png)
- [Account Deletion](../screenshots/day-02/12-event-4726-account-deletion.png)
- [Original Coverage Results](../screenshots/day-02/13-windows-security-event-coverage.png)

## 9. Limitations

This validation demonstrates local Windows Security
event coverage during a specific 24-hour period.

It does not independently verify centralized ingestion,
complete event delivery, scheduled analytics rule execution
or incident generation in Microsoft Sentinel.

## 10. Conclusion

Ten of thirteen assessed Windows Security event types
were observed locally, establishing foundational telemetry
for subsequent SIEM monitoring and detection development.

## 11. Next Steps

- Publish the corrected PowerShell script and CSV report.
- Validate centralized ingestion in LAW-SOC.
- Develop and test MITRE ATT&CK-aligned detection rules.
