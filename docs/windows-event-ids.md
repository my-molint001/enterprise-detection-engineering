# Windows Security Event ID Reference

**Author:** Aziz Ahmed Kamara

## Authentication Monitoring

| Event ID | Description |
|---|---|
| 4624 | Successful logon |
| 4625 | Failed logon |
| 4634 | Account logged off |
| 4648 | Explicit credentials used |
| 4672 | Special privileges assigned |
| 4740 | Account locked out |

## Process and Persistence Monitoring

| Event ID | Description |
|---|---|
| 4688 | Process created |
| 4698 | Scheduled task created |

## Account Management

| Event ID | Description |
|---|---|
| 4720 | User account created |
| 4722 | User account enabled |
| 4725 | User account disabled |
| 4726 | User account deleted |

## Security Group Management

| Event ID | Description |
|---|---|
| 4728 | Member added to global security group |
| 4732 | Member added to local security group |
| 4756 | Member added to universal security group |

## Security Configuration Monitoring

| Event ID | Description |
|---|---|
| 4719 | Audit policy changed |
| 1102 | Security audit log cleared |

## Detection Mapping

| Detection | Data Source | MITRE ATT&CK |
|---|---|---|
| DET-001 | Security Event 4625 | T1110.001 |
| DET-002 | Security Event 4625 | T1110.003 |
| DET-003 | Sysmon Event 1 | T1059.001 |
| DET-004 | Security Events 4728, 4732, 4756 | T1098 |

## Investigation Considerations

Individual Windows events do not independently establish malicious activity. Security analysts must consider account context, affected systems, timestamps, related events and authorization.

## References

- [Microsoft Windows Security Auditing](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/security-auditing-overview)
- [MITRE ATT&CK](https://attack.mitre.org/)
