# Week 01 — Security Telemetry Coverage Assessment

Workspace: LAW-SOC
Host: SOC-DC01
Source: Historical Day 7 screenshots, Last 7 days.

## Windows Security

| Event ID | Count | Status |
|---|---:|---|
| 4624 | 1120 | Observed |
| 4625 | 49 | Observed |
| 4672 | 1080 | Observed |
| 4688 | 5455 | Observed |
| 4720 | 2 | Observed |
| 4726 | 2 | Observed |
| 4728 | 2 | Observed |
| 4732 | 0 | Not observed |
| 4756 | Unknown | Not visible; verify |

## Sysmon

| Event ID | Count | Status |
|---|---:|---|
| 1 | 5504 | Observed |
| 3 | 42658 | Observed |
| 4 | 10 | Observed |
| 5 | 3424 | Observed; supplementary |
| 11 | 6 | Observed |
| 16 | Unknown | Not visible; verify |
| 22 | 2541 | Observed |

## Findings
Seven Windows Security target types were observed.
All four primary Sysmon detection-supporting event
types (1, 3, 11 and 22) were observed.

## Evidence
- [Windows coverage](../screenshots/day-07/02-security-event-coverage.png)
- [Sysmon coverage](../screenshots/day-07/03-sysmon-coverage.png)
- [Windows coverage query](../queries/15-security-event-coverage.kql)
- [Sysmon coverage query](../queries/16-sysmon-coverage.kql)

## Limitations
These counts are historical and sample-specific. They
do not measure the percentage of all endpoint records
successfully delivered to the workspace.
