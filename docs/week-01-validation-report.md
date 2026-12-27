
# Week 01 - Enterprise Detection Engineering Validation Report

## 1. Project Information

| Attribute | Details |
|---|---|
| Author | Aziz Ahmed Kamara |
| Project | Enterprise Detection Engineering |
| Environment | Azure SOC Laboratory |
| SIEM | Microsoft Sentinel |
| Workspace | LAW-SOC |
| Endpoint | SOC-DC01 |
| Operating System | Windows Server 2025 |
| Project Phase | Week 1 |
| Validation Date | December 27, 2026 |
| Overall Status | Core telemetry observed; remaining investigation, regression and documentation checks pending |

## 2. Executive Summary

The objective of Week 1 was to establish and validate
an Azure-hosted security monitoring environment
supporting detection engineering, endpoint monitoring,
authentication analysis and security investigations.

The project integrates Windows Security Events,
Microsoft Sysmon, Azure Monitor Agent, Log Analytics
and Microsoft Sentinel.

The validation process evaluates infrastructure
readiness, telemetry coverage, ingestion performance,
KQL query functionality and the DET-001 brute force
detection prototype.

## 3. Week 1 Milestones

| Day | Milestone | Evidence-based status |
|---|---|---|
| 01 | Azure SIEM infrastructure | Built; confirm actual network associations |
| 02 | Windows Security Auditing | 10/13 local event types observed |
| 03 | Sysmon endpoint monitoring | 6/6 local event types observed |
| 04 | Centralized telemetry ingestion | Windows and Sysmon observed; detailed regression pending |
| 05 | KQL security analysis | 18 queries published; final investigation validation pending |
| 06 | Authentication and brute force | 7/7 captured synthetic outcomes matched; live positive pending |
| 07 | Technical validation | Historical coverage captured; final performance and report review pending |

## 4. Architecture

[SIEM Architecture](../architecture/siem-architecture.md)

Windows Security Events and Sysmon telemetry are
collected from SOC-DC01 through Azure Monitor Agent
and associated data collection rules.

The telemetry is forwarded to LAW-SOC for KQL
analysis and Microsoft Sentinel security monitoring.

## 5. Infrastructure Validation

| Component | Result | Observations |
|---|---|---|
| Azure Virtual Machine | Pending | |
| Virtual Network | Pending | |
| Network Security Group | Pending | |
| Azure Monitor Agent | Pending | |
| Security Event DCR | Pending | |
| Sysmon DCR | Pending | |
| Log Analytics Workspace | Pending | |
| Microsoft Sentinel | Pending | |

## 6. Windows Security Event Coverage

| Event ID | Description | Count | Status |
|---|---|---|---|
| 4624 | Successful Logon | Pending | Pending |
| 4625 | Failed Logon | Pending | Pending |
| 4672 | Special Privileges | Pending | Pending |
| 4688 | Process Creation | Pending | Pending |
| 4720 | Account Creation | Pending | Pending |
| 4726 | Account Deletion | Pending | Pending |
| 4728 | Global Group Addition | Pending | Pending |
| 4732 | Local Group Addition | Pending | Pending |
| 4756 | Universal Group Addition | Pending | Pending |

[Detailed Telemetry Assessment](../test-results/week01-telemetry-coverage.md)

## 7. Sysmon Telemetry Validation

| Event ID | Description | Count | Status |
|---|---|---|---|
| 1 | Process Creation | Pending | Pending |
| 3 | Network Connection | Pending | Pending |
| 11 | File Creation | Pending | Pending |
| 22 | DNS Query | Pending | Pending |

## 8. SIEM Performance Metrics

| Metric | Windows Security | Sysmon |
|---|---|---|
| Events collected in 24 hours | Pending | Pending |
| Billable ingestion volume | Pending | Pending |
| Average ingestion delay | Pending | Pending |
| Median ingestion delay | Pending | Pending |
| P95 ingestion delay | Pending | Pending |
| Maximum ingestion delay | Pending | Pending |

## 9. Detection Engineering Validation

### DET-001 - Repeated Failed Windows Logons

- MITRE ATT&CK: T1110.001 - Password Guessing
- Data source: Windows Security Event ID 4625
- Detection threshold: Five failed attempts
- Time bucket: Five minutes
- Suggested severity: Medium
- Deployment status: Prototype

[Detection Logic](../detections/DET-001-brute-force-prototype.kql)

[Detection Documentation](../detections/brute-force-prototype.md)

### Detection Test Results

| Test Case | Expected | Actual | Status |
|---|---|---|---|
| Below threshold | No match | Pending | Pending |
| At threshold | Match | Pending | Pending |
| Above threshold | Match | Pending | Pending |
| Event-level positive | Match | Pending | Pending |
| Event-level negative | No match | Pending | Pending |
| Event-level boundary | Match | Pending | Pending |
| Successful logons only | No match | Pending | Pending |

[Regression Test Report](../test-results/day07-det001-regression-test.md)

## 10. Security Investigation

The Week 1 security investigation examines
PowerShell execution, endpoint process telemetry,
authentication events and associated network activity.

[PowerShell Investigation Report](../incident-reports/LAB-INV-005-powershell-investigation.md)

## 11. Findings and Corrective Actions

| Finding | Risk | Corrective Action | Status |
|---|---|---|---|
| Missing or unobserved events | Reduced visibility | Validate auditing, activity and DCR configuration | Pending |
| Missing source IP addresses | Limited attribution | Review authentication method and logon type | Pending |
| Fixed detection time buckets | Potential missed detections | Evaluate alternative detection windows | Planned |
| Failed negative detection test | Potential incorrect detection behavior | Investigate and rerun regression tests | Pending |
| Scheduled rule not deployed | No automated alerting from prototype | Deploy during Week 2 | Planned |

## 12. Technical Evidence

### Agent Health

![Agent Health](../screenshots/day-07/01-agent-health-validation.png)

### Windows Security Event Coverage

![Windows Coverage](../screenshots/day-07/02-security-event-coverage.png)

### Sysmon Coverage

![Sysmon Coverage](../screenshots/day-07/03-sysmon-coverage.png)

### Telemetry Volume

![Telemetry Volume](../screenshots/day-07/04-telemetry-volume.png)

### Ingestion Performance

![Ingestion Performance](../screenshots/day-07/05-ingestion-performance.png)

### Detection Validation

![Detection Tests](../screenshots/day-07/06-detection-test-results.png)

## 13. Limitations

- This project represents an authorized laboratory,
  not a production enterprise SOC.
- Observed event coverage does not prove complete
  event delivery.
- Synthetic detection tests do not establish
  end-to-end alert generation.
- Authentication baselines require additional
  historical observations.
- Ingestion delay is not equivalent to MTTD or MTTR.
- Detection thresholds require further tuning.

## 14. Week 2 Recommendations

1. Refine DET-001 brute force detection.
2. Develop DET-002 password spray detection.
3. Develop DET-003 suspicious PowerShell detection.
4. Develop DET-004 privileged group change detection.
5. Configure scheduled Sentinel analytics rules.
6. Implement entity mapping.
7. Validate alert and incident generation.
8. Conduct documented security incident investigations.

## 15. Conclusion

Week 1 establishes the foundational infrastructure,
security telemetry and detection engineering
capabilities required for subsequent Microsoft
Sentinel analytics rule development.

Final validation status and performance measurements
will be determined from the recorded laboratory
evidence.

## References

- https://learn.microsoft.com/en-us/azure/sentinel/
- https://learn.microsoft.com/en-us/azure/azure-monitor/
- https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon
- https://learn.microsoft.com/en-us/kusto/query/
- https://attack.mitre.org/techniques/T1110/001/
