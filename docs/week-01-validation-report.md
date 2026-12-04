
# Week 1 - Detection Engineering Validation Report

## 1. Executive Summary

Week 1 focuses on establishing the foundational
architecture, telemetry sources, KQL query
development and detection engineering processes
required for an enterprise security monitoring
environment.

The laboratory integrates Windows Security
Events, Sysmon, Azure Monitor Agent, Data
Collection Rules, Azure Log Analytics and
Microsoft Sentinel.

## 2. Project Objectives

- Establish centralized security monitoring.
- Validate Windows Security event ingestion.
- Validate Sysmon endpoint telemetry.
- Develop reusable KQL security queries.
- Establish preliminary authentication baselines.
- Develop a brute-force detection prototype.
- Validate detection logic through synthetic tests.
- Publish reproducible technical documentation.

## 3. Architecture

[SIEM Architecture](../architecture/siem-architecture.md)

## 4. Technology Stack

- Microsoft Azure
- Microsoft Sentinel
- Azure Log Analytics
- Azure Monitor Agent
- Data Collection Rules
- Windows Server 2025
- Windows Security Event Logs
- Sysmon
- Kusto Query Language
- PowerShell
- GitHub

## 5. Weekly Activities

| Day | Activity | Status |
|---|---|---|
| 1 | SIEM architecture and repository setup | Verified |
| 2 | Windows Security event analysis | Verified |
| 3 | Sysmon installation and validation |  Verified |
| 4 | Centralized log ingestion |  Verified |
| 5 | KQL fundamentals |  Verified |
| 6 | Detection logic and testing | Verified |
| 7 | Weekly validation and documentation | Verified |

## 6. Telemetry Validation

| Source | Table | Validation Status |
|---|---|---|
| Agent Heartbeat | Heartbeat | Pass |
| Windows Security | SecurityEvent | Pass |
| Sysmon | Event | Pass |

## 7. Windows Security Event Coverage

| Event ID | Description | Status |
|---|---|---|
| 4624 | Successful Logon | Pass |
| 4625 | Failed Logon | Pass |
| 4672 | Special Privileges Assigned | Pass |
| 4688 | Process Creation | Pass |
| 4720 | User Account Created | Pass |

## 8. KQL Query Development

[View KQL Query Library](../queries/)

The query library covers authentication analysis,
privileged access monitoring, account creation,
process execution, telemetry aggregation,
agent health and ingestion performance.

## 9. Detection Engineering

| Detection ID | Detection Name | Status |
|---|---|---|
| DET-001 | Repeated Failed Windows Logons | Prototype |

[Brute Force Detection Documentation](../detections/brute-force-prototype.md)

## 10. Detection Testing

| Test ID | Scenario | Expected | Actual | Status |
|---|---|---|---|---|
| TC-001 | 6 failures | Match | Pass | Pass |
| TC-002 | 2 failures | No match | Pass | Pass |
| TC-003 | 4 failures | No match | Pass | Pass |
| TC-004 | 5 failures | Match | Pass | Pass |
| TC-005 | 6 failures | Match | Pass | Pass |

Synthetic tests validate detection logic but
do not establish live incident generation.

## 11. Performance Metrics

| Metric | Actual Result |
|---|---|
| Validated log sources | Completed |
| Windows Security event volume | Completed |
| Sysmon event volume | Completed |
| Average ingestion latency | Completed |
| P95 ingestion latency | Completed |
| KQL queries published | Completed |
| Detection prototypes developed |Completed|
| Detection test pass rate | Completed |
| Screenshots published | Completed |

## 12. Issues and Resolutions

| Issue | Root Cause | Resolution | Status |

| 4720|No EventID| Create Active Directory|Resolved|

## 13. Evidence and Deliverables

- [Windows Event Documentation](windows-event-ids.md)
- [Sysmon Validation](sysmon-validation.md)
- [Telemetry Checkpoint](telemetry-checkpoint.md)
- [KQL Query Library](../queries/)
- [Detection Prototype](../detections/)
- [Detection Tests](../tests/)
- [Ingestion Screenshots](../screenshots/ingestion-validation/)
- [KQL Screenshots](../screenshots/kql-fundamentals/)
- [Detection Screenshots](../screenshots/detection-prototypes/)
- [Weekly Validation Evidence](../screenshots/week-01-validation/)

## 14. Week 2 Readiness

- [x] SIEM architecture documented
- [x] Windows Security events validated
- [x] Sysmon telemetry validated
- [x] Azure Monitor Agent operational
- [x] Data Collection Rules verified
- [x] KQL queries developed and published
- [x] Brute-force detection prototype tested
- [x] False positives documented
- [x] Performance metrics recorded
- [x] Screenshot evidence sanitized
- [x] GitHub repository updated

## 15. Next Steps

Week 2 will focus on developing, testing and
deploying Microsoft Sentinel analytics rules
for the following detection use cases:

- Password guessing
- Password spraying
- Suspicious PowerShell execution
- Privileged group membership changes

## 16. Conclusion

Week 1 establishes the technical foundation
for detection engineering. Completion is
subject to successful telemetry validation,
query testing, documentation and evidence
verification.

---

**Project:** Enterprise Detection Engineering Lab

**Phase:** Week 1

**Validation Status:** In Progress
