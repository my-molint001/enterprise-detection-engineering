
# DET-003 - Suspicious PowerShell Execution

## Objective

Identify potentially suspicious PowerShell
execution using Sysmon process creation events.

## Detection Configuration

| Property | Value |
|---|---|
| Detection ID | DET-003 |
| Data Table | Event |
| Data Source | Sysmon |
| Event ID | 1 |
| Detection Window | 5 minutes |
| Severity | Medium |
| MITRE ATT&CK | T1059.001 |
| Status | Pending deployment |

## Detection Hypothesis

PowerShell processes containing potentially
suspicious command-line arguments may indicate
unauthorized script execution.

## Detection Logic

[KQL Detection Rule](DET-003-suspicious-powershell.kql)

## Detection Indicators

- EncodedCommand
- WindowStyle Hidden
- ExecutionPolicy Bypass

## Test Results

| Scenario | Expected | Actual | Status |
|---|---|---|---|
| Harmless hidden PowerShell | Match | Pending | Pending |
| Normal Get-Date command | No match | Pending | Pending |
| Synthetic encoded command | Match | Pending | Pending |

## Potential False Positives

- Administrative scripts
- Software deployment automation
- System maintenance
- Authorized security tools

## Investigation Procedure

- Examine the full command line.
- Identify the parent process.
- Identify the executing user.
- Review associated process activity.
- Correlate with authentication events.
- Determine whether execution was authorized.

## Limitations

String matching does not detect every
PowerShell execution technique.

Suspicious arguments alone do not prove
malicious activity.

## Validation Status

- [ ] Sysmon Event ID 1 verified
- [ ] Sysmon fields extracted
- [ ] Detection query developed
- [ ] Positive test passed
- [ ] Negative test passed
- [ ] Synthetic tests completed
- [ ] False positives documented
- [ ] Screenshot evidence published
- [ ] Analytics rule deployed
- [ ] Live alert generation verified
