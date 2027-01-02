
# KQL Security Monitoring Query Library

## Day 02 - Windows Security Auditing

These queries support Windows security monitoring,
authentication analysis, process monitoring and
account management investigations.

| Query | Purpose |
|---|---|
| [Windows Security Events](day02-windows-security-events.kql) | General security monitoring |
| [Successful Logons](day02-successful-logons.kql) | Event ID 4624 |
| [Failed Logons](day02-failed-logons.kql) | Event ID 4625 |
| [Process Creation](day02-process-creation.kql) | Event ID 4688 |
| [Privileged Logons](day02-privileged-logons.kql) | Event ID 4672 |
| [Account Management](day02-account-management.kql) | Account and group changes |
| [Event Distribution](day02-event-distribution.kql) | Telemetry visualization |

## Environment

- Microsoft Azure
- Windows Server 2025
- SOC-DC01
- LAW-SOC
- Microsoft Sentinel

## Validation Status

- Query development: Completed
- Local Windows auditing: Pending verification
- Centralized ingestion: Pending Day 4
- KQL execution testing: Pending Day 4

## Detection Engineering Relevance

These queries establish the foundation for:

- DET-001: Brute Force Detection
- DET-002: Password Spray Detection
- DET-003: Suspicious PowerShell Investigation
- DET-004: Privileged Group Membership Changes


## Day 03 — Sysmon Endpoint Telemetry Queries

- [day03 powershell monitoring](day03-powershell-monitoring.kql)
- [day03 suspicious powershell preview](day03-suspicious-powershell-preview.kql)
- [day03 sysmon dns monitoring](day03-sysmon-dns-monitoring.kql)
- [day03 sysmon event coverage](day03-sysmon-event-coverage.kql)
- [day03 sysmon event distribution](day03-sysmon-event-distribution.kql)
- [day03 sysmon file creation](day03-sysmon-file-creation.kql)
- [day03 sysmon network connections](day03-sysmon-network-connections.kql)
- [day03 sysmon process creation](day03-sysmon-process-creation.kql)
- [day03 sysmon telemetry](day03-sysmon-telemetry.kql)

Validation: local event types observed; cloud
execution and parsed fields validated separately
during Day 4.

## Day 04 - Centralized Security Telemetry

### Agent Health

- [Heartbeat Validation](day04-heartbeat-validation.kql)
- [Agent Health Monitoring](day04-agent-health.kql)

### Windows Security Events

- [Security Event Ingestion](day04-security-event-ingestion.kql)
- [Security Event Coverage](day04-security-event-coverage.kql)
- [Successful Logons](day04-successful-logon-validation.kql)
- [Failed Logons](day04-failed-logon-validation.kql)
- [Windows Process Creation](day04-windows-process-validation.kql)

### Sysmon Monitoring

- [Sysmon Ingestion](day04-sysmon-ingestion.kql)
- [Sysmon Coverage](day04-sysmon-event-coverage.kql)
- [Sysmon Process Validation](day04-sysmon-process-validation.kql)
- [Live PowerShell Validation](day04-live-powershell-validation.kql)

### Multi-Source Telemetry

- [Unified Security Telemetry](day04-unified-security-telemetry.kql)
- [Telemetry Volume](day04-telemetry-volume.kql)
- [Telemetry Trends](day04-telemetry-trends.kql)

### Performance and Cost

- [Ingestion Latency](day04-ingestion-latency.kql)
- [Billable Data Volume](day04-billable-data-volume.kql)

### Validation Reports

- [KQL Regression Testing](../test-results/day04-kql-regression-testing.md)
- [Ingestion Performance](../test-results/day04-ingestion-performance.md)


## Day 05 - KQL Fundamentals

### Core Security Monitoring

| Query | Description |
|---|---|
| [01 - Security Events](01-security-events.kql) | General Windows Security monitoring |
| [02 - Successful Logons](02-successful-logons.kql) | Event ID 4624 |
| [03 - Failed Logons](03-failed-logons.kql) | Event ID 4625 |
| [04 - Event Counts](04-event-counts.kql) | Telemetry distribution |
| [05 - Sysmon Processes](05-sysmon-processes.kql) | Sysmon Event ID 1 |
| [06 - Privileged Logons](06-privileged-logons.kql) | Event ID 4672 |
| [07 - Account Creation](07-account-creation.kql) | Event ID 4720 |
| [08 - Process Creation](08-process-creation.kql) | Event ID 4688 |
| [09 - PowerShell Monitoring](09-powershell-monitoring.kql) | PowerShell field extraction |
| [10 - Agent Health](10-agent-health.kql) | Heartbeat monitoring |

### Advanced KQL Practice

- [PowerShell Classification](day05-powershell-classification.kql)
- [Unique Accounts](day05-unique-accounts.kql)
- [Top Processes](day05-top-processes.kql)
- [Authentication Trends](day05-authentication-trends.kql)
- [KQL Variables](day05-kql-variables.kql)

### Security Investigation Queries

- [PowerShell Investigation](day05-powershell-investigation.kql)
- [Authentication Investigation](day05-authentication-investigation.kql)
- [Network Investigation](day05-powershell-network-investigation.kql)

### Documentation

- [KQL Fundamentals](../docs/kql-fundamentals.md)
- [Investigation Report](../incident-reports/LAB-INV-005-powershell-investigation.md)
- [Screenshot Evidence](../screenshots/day-05/)
- [Validation Report](docs/week-01-validation-report.md)
- [SIEM Performance Scorecard](test-results/week01-performance-scorecard.md)


## Day 06 - Authentication Analysis

| Query | Security Use Case |
|---|---|
| [11 - Failed Logons by Account](11-failed-logons-by-account.kql) | Identify accounts with repeated authentication failures |
| [12 - Failed Logons by IP](12-failed-logons-by-ip.kql) | Investigate authentication sources and targeted accounts |
| [13 - Authentication Trends](13-authentication-trends.kql) | Identify authentication spikes and establish baselines |
| [14 - Authentication Comparison](14-authentication-comparison.kql) | Calculate authentication failure rates |

### Detection Engineering

- [DET-001 Brute Force Prototype](../detections/DET-001-brute-force-prototype.kql)
- [Detection Documentation](../detections/brute-force-prototype.md)

### Detection Validation

- [Threshold Boundary Test](../tests/DET-001-boundary-test.kql)
- [Event-Level Detection Test](../tests/DET-001-event-level-test.kql)

### Evidence

[Day 06 Screenshots](../screenshots/day-06/)


## Day 07 - Telemetry Validation and SIEM Performance

| Query | Security Engineering Use Case |
|---|---|
| [Agent Health Validation](day07-agent-health-validation.kql) | Verify Azure Monitor Agent connectivity |
| [15 - Security Event Coverage](15-security-event-coverage.kql) | Identify observed and missing Windows Security Events |
| [16 - Sysmon Coverage](16-sysmon-coverage.kql) | Validate endpoint security telemetry |
| [17 - Telemetry Volume](17-telemetry-volume.kql) | Measure collected security event volume |
| [Billable Ingestion Volume](day07-billable-ingestion-volume.kql) | Measure billable data ingestion |
| [18 - Ingestion Performance](18-ingestion-performance.kql) | Measure average, median and P95 ingestion delay |

## Week 1 Validation

- [Telemetry Coverage Assessment](../test-results/week01-telemetry-coverage.md)
- [DET-001 Regression Tests](../test-results/day07-det001-regression-test.md)
- [Week 1 Validation Report](../docs/week-01-validation-report.md)
- [Day 07 Technical Evidence](../screenshots/day-07/)


## Day 09 - Password Spray Detection and Investigation

| Query | Purpose |
|---|---|
| [Authentication Source IP Coverage](authentication-source-ip-coverage.kql) | Evaluate source address availability |
| [Query 20 - Password Spray Hunting](20-password-spray-hunting.kql) | Identify historical multi-account authentication failure patterns |
| [Source IP Investigation](day09-source-ip-investigation.kql) | Investigate authentication activity associated with a specific source |
| [Password Spray Success Correlation](day09-password-spray-success-correlation.kql) | Identify successful authentication involving previously targeted accounts |

### Detection Use Case

DET-002 - Windows Password Spraying

MITRE ATT&CK: T1110.003

### Supporting Documentation

- [DET-002 Detection](../detections/DET-002-password-spray.md)
- [Validation Results](../test-results/day09-det002-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-009-password-spray-investigation.md)


## Day 10 - Suspicious PowerShell Detection

| Query | Purpose |
|---|---|
| [Query 21 - Sysmon Process Analysis](21-sysmon-process-analysis.kql) | Extract Sysmon process creation fields |
| [Query 22 - PowerShell Activity Baseline](22-powershell-activity-baseline.kql) | Review normal PowerShell activity |
| [PowerShell Process Investigation](day10-powershell-process-investigation.kql) | Investigate suspicious process execution |
| [Parent-Child Process Correlation](day10-parent-child-process-correlation.kql) | Reconstruct process relationships |
| [PowerShell Network Investigation](day10-powershell-network-investigation.kql) | Correlate process and network telemetry |
| [Authentication Context](day10-powershell-authentication-context.kql) | Review related Windows authentication activity |

### Detection Use Case

DET-003 - Suspicious PowerShell Execution

MITRE ATT&CK: T1059.001

### Supporting Documentation

- [DET-003 Detection](../detections/DET-003-suspicious-powershell.md)
- [Synthetic Validation](../test-results/day10-det003-validation.md)
- [Live Validation](../test-results/day10-det003-live-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-010-powershell-investigation.md)


## Day 11 - Privileged Group Membership Detection

| Query | Purpose |
|---|---|
| [Query 23 - Group Membership Changes](23-security-group-membership-changes.kql) | Review security group additions |
| [Query 24 - Privileged Group Additions](24-privileged-group-additions.kql) | Identify selected privileged group changes |
| [Query 25 - Membership Activity Summary](25-group-membership-activity-summary.kql) | Summarize account management activity |
| [Group Investigation](day11-group-membership-investigation.kql) | Identify actor, group and affected account |
| [Account Creation Investigation](day11-account-creation-investigation.kql) | Review recently created accounts |
| [Account Group Correlation](day11-account-group-correlation.kql) | Correlate account creation and group additions |
| [Actor Authentication Investigation](day11-actor-authentication-investigation.kql) | Review actor authentication context |
| [Privileged Logon Context](day11-privileged-logon-context.kql) | Review privileged logon events |
| [Cleanup Validation](day11-test-account-cleanup-validation.kql) | Verify test resource cleanup |

### Detection Use Case

DET-004 - Privileged Group Membership Changes

MITRE ATT&CK: T1098.007

### Supporting Documentation

- [Detection Rule](../detections/DET-004-privileged-group-changes.md)
- [Synthetic Validation](../test-results/day11-det004-validation.md)
- [Live Validation](../test-results/day11-det004-live-validation.md)
- [Investigation Report](../incident-reports/LAB-INV-011-privileged-group-investigation.md)

## Day 13 - End-to-End Detection Validation

### Telemetry and Ingestion

- [Agent Health](day13-agent-health.kql)
- [Ingestion Latency](day13-ingestion-latency-analysis.kql)
- [Authentication Source IP Coverage](day13-authentication-source-ip-coverage.kql)

### Detection Validation

- [DET-001 Historical Validation](day13-det001-historical-validation.kql)
- [DET-002 Historical Validation](day13-det002-historical-validation.kql)
- [DET-003 End-to-End Validation](det003-end-to-end-validation.kql)
- [DET-004 Group Membership Validation](day13-det004-group-membership-validation.kql)

### Alert Monitoring

- [Security Alert Validation](sentinel-alert-validation.kql)
- [DET-003 Alert Marker Validation](day13-det003-alert-marker-validation.kql)
- [Detection Alert Counts](sentinel-alert-counts.kql)
- [Security Alert Trends](day13-security-alert-trends.kql)

### Analytics Health

- [Analytics Rule Health](sentinel-analytics-rule-health.kql)
- [Analytics Health Summary](day13-analytics-health-summary.kql)
- [Analytics Rule Failures](day13-analytics-rule-failures.kql)

### Incident Correlation

- [Alert-to-Incident Correlation](day13-alert-incident-correlation.kql)

### Documentation

- [Day 13 Technical Report](../docs/day13-end-to-end-detection-validation.md)
- [Phase 1 Validation](../test-results/phase-1-validation.md)


## Day 14 - Security Incident Investigation

### Alert and Incident Analysis

- [DET-003 Alert Identification](day14-det003-alert-identification.kql)
- [Alert-Incident Correlation](sentinel-alert-incident-correlation.kql)
- [Alert Evidence](day14-det003-alert-evidence.kql)
- [Incident Entity Analysis](day14-incident-entity-analysis.kql)

### Endpoint Investigation

- [Query 21 - PowerShell Investigation](21-powershell-incident-investigation.kql)
- [Query 22 - Authentication Correlation](22-incident-authentication-correlation.kql)
- [PowerShell Network Investigation](day14-powershell-network-investigation.kql)
- [Child Process Analysis](day14-powershell-child-process-analysis.kql)
- [Privilege Escalation Review](day14-privilege-escalation-review.kql)

### Incident Response

- [Unified Incident Timeline](day14-unified-incident-timeline.kql)
- [Incident Closure Validation](day14-incident-closure-validation.kql)
- [Ingestion Performance](day14-ingestion-performance.kql)

### Reports

- [INC-001 Investigation](../incident-reports/INC-001-powershell-investigation.md)
- [Week 2 Validation](../docs/week-02-validation-report.md)
- [MITRE ATT&CK Coverage](../docs/mitre-attack-coverage.md)





