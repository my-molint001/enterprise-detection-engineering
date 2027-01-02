
# MITRE ATT&CK Detection Coverage

## Enterprise Detection Engineering

| Detection ID | Detection Name | Tactic | Technique | Telemetry |
|---|---|---|---|---|
| DET-001 | Repeated Failed Windows Logons | Credential Access | T1110.001 | SecurityEvent 4625 |
| DET-002 | Windows Password Spraying | Credential Access | T1110.003 | SecurityEvent 4625 |
| DET-003 | Suspicious PowerShell Execution | Execution | T1059.001 | Sysmon Event ID 1 |
| DET-004 | Privileged Group Membership Changes | Persistence / Privilege Escalation | T1098.007 | SecurityEvent 4728, 4732, 4756 |

## Coverage Limitations

- Detection rules cover selected behaviors rather than
  every implementation of a MITRE ATT&CK technique.
- Coverage depends on available telemetry.
- Missing and late-arriving events may reduce effectiveness.
- Synthetic and live validation are recorded separately.

## References

- https://attack.mitre.org/techniques/T1110/001/
- https://attack.mitre.org/techniques/T1110/003/
- https://attack.mitre.org/techniques/T1059/001/
- https://attack.mitre.org/techniques/T1098/007/
