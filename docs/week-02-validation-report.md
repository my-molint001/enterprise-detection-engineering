# Week 2 - Technical Validation Report

Author: Aziz Ahmed Kamara
Workspace: LAW-SOC
Environment: Azure SOC Laboratory

## Validation Results

| Test ID | Validation | Result | Evidence |
|---|---|---|---|
| TC-014-01 | Windows Security telemetry verified | Pass | Not recorded |
| TC-014-02 | Sysmon telemetry verified | Pass | Not recorded |
| TC-014-03 | Azure Monitor Agent health verified | Pass | Not recorded |
| TC-014-04 | DET-001 synthetic logic validated | Pass | Not recorded |
| TC-014-05 | DET-002 synthetic logic validated | Pass | Not recorded |
| TC-014-06 | DET-003 synthetic logic validated | Pass | Not recorded |
| TC-014-07 | DET-004 synthetic logic validated | Pass | Not recorded |
| TC-014-08 | DET-001 deployment verified | Pass | Not recorded |
| TC-014-09 | DET-002 deployment verified | Pass | Not recorded |
| TC-014-10 | DET-003 deployment verified | Pass | Not recorded |
| TC-014-11 | DET-004 deployment verified | Pass | Not recorded |
| TC-014-12 | DET-003 live positive test verified | Pass | Not recorded |
| TC-014-13 | DET-003 live negative test verified | Pass | Not recorded |
| TC-014-14 | Scheduled security alert correlated | Pass | Not recorded |
| TC-014-15 | Incident correlation verified | Pass | Not recorded |
| TC-014-16 | Process evidence investigated | Pass | Not recorded |
| TC-014-17 | Authentication activity investigated | Fail | Not recorded |
| TC-014-18 | Network and child process activity reviewed | Fail | Not recorded |
| TC-014-19 | Privilege escalation activity reviewed | Pass | Not recorded |
| TC-014-20 | Incident timeline completed | Pass | Not recorded |
| TC-014-21 | MITRE ATT&CK mapping documented | Pass | Not recorded |
| TC-014-22 | Incident classification justified | Pass | Not recorded |
| TC-014-23 | Incident closure verified | Pass | Not recorded |
| TC-014-24 | Ingestion performance assessed | Pass | Not recorded |
| TC-014-25 | GitHub technical evidence published | Pass | Not recorded |

## Summary

- Total checks: 25
- Passed: 23
- Failed: 2
- Unverified: 0
- Validation completion: 92%

## Engineering Findings

Day 13 recorded P95 ingestion latency was 611 seconds for Windows Security and 600 seconds for Sysmon. Further ingestion-aware tuning is recommended.

## Supporting Evidence

- [Incident Investigation](../incident-reports/INC-001-powershell-investigation.md)
- [MITRE ATT&CK Coverage](mitre-attack-coverage.md)
- [Day 14 Screenshots](../screenshots/day-14/)
