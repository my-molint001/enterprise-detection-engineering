# enterprise-detection-engineering
Enterprise detection engineering lab featuring Microsoft Sentinel, KQL, Sysmon, threat hunting, and incident investigation.


# Enterprise Detection Engineering

## Project Overview

This project demonstrates the design and implementation
of an enterprise-inspired Security Operations Center (SOC)
using Microsoft Azure and Microsoft Sentinel.

The laboratory focuses on security telemetry collection,
KQL detection engineering, threat detection, incident
investigation and security monitoring.

## Project Objectives

- Build a centralized SIEM architecture in Azure.
- Configure Windows Security Event collection.
- Implement Sysmon endpoint monitoring.
- Configure Azure Monitor Agent and Data Collection Rules.
- Develop custom KQL detection rules.
- Map detections to MITRE ATT&CK.
- Investigate and document security incidents.

## Laboratory Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Resource Group | RG-SOC-LAB |
| Virtual Network | SOC-VNET |
| Windows Server | SOC-DC01 |
| Operating System | Windows Server 2025 |
| Log Analytics Workspace | LAW-SOC |
| SIEM | Microsoft Sentinel |
| Endpoint Monitoring | Sysmon |
| Collection Agent | Azure Monitor Agent |
| Query Language | KQL |

## Architecture

[View SIEM Architecture](architecture/siem-architecture.md)


## SIEM Architecture

![Enterprise SIEM Architecture](screenshots/day-01/07-siem-architecture.png)

[View Detailed Architecture](architecture/siem-architecture.md)

## Azure Infrastructure

### Resource Group

![Azure Resource Group](screenshots/day-01/01-azure-resource-group.png)

### Microsoft Sentinel

![Microsoft Sentinel](screenshots/day-01/06-sentinel-workspace.png)

[View All Day 1 Infrastructure Evidence](screenshots/day-01/)


## Detection Engineering Roadmap

| Detection ID | Detection Name | MITRE ATT&CK | Status |
|---|---|---|---|
| DET-001 | Brute Force Authentication | T1110.001 | Prototype; 7/7 captured synthetic outcomes matched |
| DET-002 | Password Spraying | T1110.003 |  Detection published; synthetic validation documented; deployment pending |
| DET-003 | Suspicious PowerShell | T1059.001 | 12/12 synthetic outcomes matched; local tests observed; cloud validation pending|
| DET-004 | Privileged Group Changes | T1098 | Planned |

## Project Progress

- [x] Day 1 - Azure SIEM Infrastructure
- [x] Day 2 - Windows Security Auditing
- [x] Day 3 - Sysmon Installation
- [x] Day 4 - Centralized Log Ingestion
- [x] Day 5 - KQL Fundamentals
- [x] Day 6 - Authentication Analysis
- [x] Day 7 - Week 1 Validation
- [x] Day 8 - Brute Force Detection
- [x] Day 9 - Password Spray Detection
- [x] Day 10 - Suspicious PowerShell Detection
- [x] Day 11 - Privileged Group Detection
- [x] Day 12 - Analytics Rule Deployment
- [x] Day 13 - Detection Validation
- [x] Day 14 - Incident Investigation

## Technical Evidence

[Day 1 Infrastructure Screenshots](screenshots/day-01/)


## Day 02 - Windows Security Auditing

### Technical Implementation

- Windows Advanced Audit Policy configuration
- Successful and failed authentication auditing
- Process creation and command-line auditing
- Account and security group management monitoring
- PowerShell-based security event validation
- Foundational KQL monitoring queries

### Documentation

- [Windows Audit Policy](docs/windows-audit-policy.md)
- [Windows Event ID Reference](docs/windows-event-ids.md)
- [PowerShell Scripts](scripts/)
- [KQL Query Library](queries/)
- [Day 2 Evidence](screenshots/day-02/)

### Security Audit Policy

![Audit Policy](screenshots/day-02/04-audit-policy-after-configuration.png)

### Process Creation Monitoring

![Process Creation](screenshots/day-02/08-event-4688-process-creation.png)

### Security Event Coverage

![Event Coverage](screenshots/day-02/13-windows-security-event-coverage.png)


## Day 03 - Sysmon Endpoint Security Monitoring

### Technical Implementation

- Microsoft Sysmon installation and configuration
- Process creation monitoring
- Network connection monitoring
- File creation monitoring
- DNS query monitoring
- PowerShell execution analysis
- Automated PowerShell telemetry validation
- Foundational Sysmon KQL query development

### Technical Documentation

- [Sysmon Validation](docs/sysmon-validation.md)
- [Sysmon Configuration](config/sysmon-config.xml)
- [PowerShell Validation Script](scripts/validate-sysmon-events.ps1)
- [CSV Validation Report](test-results/day03-sysmon-coverage.csv)
- [Day 3 Evidence](screenshots/day-03/)

### Process Creation Monitoring

![Process Creation](screenshots/day-03/07-sysmon-event01-process-creation.png.png)

### Network Connection Monitoring

![Network Monitoring](screenshots/day-03/08-sysmon-event03-network-connection.png.png)

### Suspicious PowerShell Analysis

![PowerShell Analysis](screenshots/day-03/12-sysmon-suspicious-powershell.png.png)

### Automated Telemetry Validation

![Sysmon Coverage](screenshots/day-03/13-sysmon-event-coverage.png.png)

### Centralized Ingestion Status

## Day 04 - Centralized Security Telemetry Ingestion

### Technical Implementation

- Azure Monitor Agent deployment
- Managed identity authentication
- Windows Security Events via AMA connector
- Custom Windows Security Data Collection Rule
- Custom Sysmon Data Collection Rule
- Centralized Log Analytics ingestion
- Agent heartbeat monitoring
- Multi-source security telemetry analysis
- Ingestion latency measurement
- Billable data volume monitoring
- KQL regression testing

### Data Collection Rules

- [Windows Security DCR](config/dcr-security-windows.md)
- [Sysmon DCR](config/dcr-sysmon-windows.md)

### Technical Documentation

- [Telemetry Validation Report](docs/telemetry-checkpoint.md)
- [SIEM Architecture](architecture/siem-architecture.md)
- [KQL Query Library](queries/)
- [Day 04 Screenshots](screenshots/day-04/)
- [KQL Regression Testing](test-results/day04-kql-regression-testing.md)
- [Ingestion Performance](test-results/day04-ingestion-performance.md)
- [Day 3 Validation Report](test-results/day-03-sysmon-validation.md)
- [Day 4 Technical Validation](test-results/day04-technical-validation.md)
- [KQL Regression Testing](test-results/day04-kql-regression-testing.md)
- [Ingestion Performance](test-results/day04-ingestion-performance.md)

### Azure Monitor Agent

![Azure Monitor Agent](screenshots/day-04/03-azure-monitor-agent-installed.png.png)

### Data Collection Rules

![Data Collection Rules](screenshots/day-04/12-both-data-collection-rules.png)

### Heartbeat Validation

![Heartbeat](screenshots/day-04/14-heartbeat-validation.png)

### Windows Security Ingestion

![SecurityEvent](screenshots/day-04/16-security-event-ingestion.png)

### Sysmon Ingestion

![Sysmon](screenshots/day-04/21-sysmon-event-ingestion.png)

### Live PowerShell Validation

![PowerShell](screenshots/day-04/24-live-powershell-validation.png)

### Ingestion Performance

![Ingestion Latency](screenshots/day-04/28-ingestion-latency-measurement.png)

### Project Status

Centralized telemetry validation is documented in
the Day 04 technical report.

Next phase: KQL fundamentals and security analysis.


## Day 05 - KQL Fundamentals and Security Analysis

### Technical Implementation

- Windows Security Event analysis
- Successful and failed authentication monitoring
- Privileged account monitoring
- Account creation monitoring
- Windows and Sysmon process analysis
- PowerShell field extraction
- Security telemetry visualization
- Azure Monitor Agent health monitoring
- Controlled PowerShell security investigation

### Technical Documentation

- [KQL Fundamentals](docs/kql-fundamentals.md)
- [KQL Query Library](queries/)
- [KQL Validation Report](test-results/day05-kql-validation.md)
- [PowerShell Investigation](incident-reports/LAB-INV-005-powershell-investigation.md)
- [Day 05 Evidence](screenshots/day-05/)

### Failed Authentication Monitoring

![Failed Authentication](screenshots/day-05/04-failed-logons.png)

### Security Event Distribution

![Event Distribution](screenshots/day-05/05-event-counts.png)

### PowerShell Monitoring

![PowerShell Monitoring](screenshots/day-05/10-powershell-monitoring.png)

### PowerShell Classification

![PowerShell Classification](screenshots/day-05/11-powershell-classification.png)

### Authentication Trends

![Authentication Trends](screenshots/day-05/15-authentication-trends.png)

### Investigation Evidence

![PowerShell Investigation](screenshots/day-05/17-powershell-investigation.png)

## Day 06 - Authentication Analysis and Brute Force Detection

### Technical Implementation

- Failed authentication analysis by account
- Failed authentication analysis by source IP
- Authentication trend visualization
- Authentication failure rate calculation
- MITRE ATT&CK-aligned detection development
- DET-001 brute force detection prototype
- Positive and negative detection testing
- Threshold boundary validation

### Detection Engineering

| Attribute | Configuration |
|---|---|
| Detection ID | DET-001 |
| Detection Name | Repeated Failed Windows Logons |
| Event ID | 4625 |
| MITRE ATT&CK | T1110.001 |
| Threshold | 5 failed attempts |
| Time Bucket | 5 minutes |
| Severity | Medium |
| Status | Prototype |

### Technical Documentation

- [Detection Logic](detections/DET-001-brute-force-prototype.kql)
- [Detection Documentation](detections/brute-force-prototype.md)
- [Detection Inventory](detections/)
- [Boundary Tests](tests/DET-001-boundary-test.kql)
- [Event-Level Tests](tests/DET-001-event-level-test.kql)
- [Validation Report](test-results/day06-detection-validation.md)

- [Week 1 Validation Report](docs/week-01-validation-report.md)
- [Telemetry Coverage Assessment](test-results/week01-telemetry-coverage.md)
- [Performance Scorecard](test-results/week01-performance-scorecard.md)
- [DET-001 Regression Tests](test-results/day07-det001-regression-test.md)
- [Day 7 Technical Evidence](screenshots/day-07/)

### Authentication Analysis

![Failed Logons](screenshots/day-06/01-failed-logons-by-account.png)

### Authentication Trends

![Authentication Trends](screenshots/day-06/03-authentication-trends.png)

### Detection Prototype

![DET-001 Prototype](screenshots/day-06/05-brute-force-prototype.png)

### Detection Validation

![Boundary Tests](screenshots/day-06/06-brute-force-boundary-test.png)

![Event-Level Tests](screenshots/day-06/07-brute-force-event-level-test.png)

### Next Milestone

Day 07 - Week 1 Telemetry Validation and Portfolio Review.


## Week 01 - SIEM Infrastructure and Detection Engineering

### Project Milestones

- [x] Day 01 - Azure SIEM Infrastructure
- [x] Day 02 - Windows Security Auditing
- [x] Day 03 - Sysmon Endpoint Monitoring
- [x] Day 04 - Centralized Security Telemetry
- [x] Day 05 - KQL Security Analysis
- [x] Day 06 - Authentication and Brute Force Detection
- [x] Day 07 - Technical Validation and Portfolio Review

### Technical Capabilities

- Azure security monitoring infrastructure
- Windows advanced audit policy configuration
- Sysmon endpoint telemetry collection
- Azure Monitor Agent and data collection rules
- Microsoft Sentinel and Log Analytics
- KQL security analytics
- Authentication behavior analysis
- MITRE ATT&CK-aligned detection engineering
- Detection testing and regression validation
- Security telemetry coverage analysis
- SIEM ingestion performance measurement

### Week 1 Validation Metrics

| Metric | Result |
|---|---|
| Windows Security coverage | 7 target event types observed in historical workspace capture |
| Sysmon coverage | 4/4 primary target types observed in historical workspace capture |
| Security events collected in 24 hours | See labeled performance scorecard |
| Average ingestion delay | See labeled performance scorecard |
| P95 ingestion delay | See labeled performance scorecard |
| DET-001 synthetic tests | 7/7 captured outcomes matched |
| Scheduled analytics rules | Week 2; not yet validated |

### Technical Documentation

- [SIEM Architecture](architecture/siem-architecture.md)
- [KQL Query Library](queries/)
- [Detection Engineering Library](detections/)
- [Week 1 Validation Report](docs/week-01-validation-report.md)
- [Telemetry Coverage Assessment](test-results/week01-telemetry-coverage.md)
- [DET-001 Regression Tests](test-results/day07-det001-regression-test.md)
- [PowerShell Investigation](incident-reports/LAB-INV-005-powershell-investigation.md)

### Security Telemetry Coverage

![Windows Security Coverage](screenshots/day-07/02-security-event-coverage.png)

![Sysmon Coverage](screenshots/day-07/03-sysmon-coverage.png)

### SIEM Performance

![Ingestion Performance](screenshots/day-07/05-ingestion-performance.png)

### Detection Validation

![DET-001 Tests](screenshots/day-07/06-detection-test-results.png)

### Next Phase

Week 02 - MITRE ATT&CK-Aligned Detection Engineering,
Microsoft Sentinel Analytics Rules and Security
Incident Investigation.


## Week 02 - Detection Engineering

### Day 08 - DET-001 Brute Force Detection

Developed a configurable Microsoft Sentinel
detection for repeated failed Windows
authentication attempts.

### Technical Implementation

- Windows Security Event ID 4625 analysis
- Configurable authentication failure threshold
- Five-minute detection lookback
- Account, domain and computer grouping
- Source IP evidence collection
- MITRE ATT&CK T1110.001 mapping
- Positive, negative and boundary testing
- Failed-to-successful authentication correlation
- False-positive and detection limitation analysis

### Detection Artifacts

- [DET-001 Detection Rule](detections/DET-001-brute-force.kql)
- [Detection Documentation](detections/DET-001-brute-force.md)
- [Automated Validation Query](tests/DET-001-validation.kql)
- [Validation Results](test-results/day08-det001-validation.md)
- [Investigation Report](incident-reports/LAB-INV-008-brute-force-investigation.md)
- [Authentication Correlation Query](queries/19-failed-then-successful-logons.kql)

### Validation Metrics

| Metric | Result |
|---|---|
| Detection threshold | 5 |
| Lookback | 5 minutes |
| Synthetic tests designed | 10 |
| Synthetic tests passed | Pending |
| Live telemetry verification | Pending |
| Scheduled analytics deployment | Planned Day 12 |

### Detection Evidence

![DET-001 Detection](screenshots/day-08/05-day08-det001-detection-rule.png)

![Detection Validation](screenshots/day-08/06-day08-det001-synthetic-validation.png)

![Authentication Correlation](screenshots/day-08/10-day08-failed-then-successful-logons.png)

### Day 09 - DET-002 Password Spray Detection

Developed a Microsoft Sentinel detection for
failed authentication activity targeting
multiple distinct accounts from a common
source IP address.

#### Technical Implementation

- Windows Security Event ID 4625 analysis
- Authentication source IP coverage assessment
- Distinct target account aggregation
- Account and domain normalization
- Configurable detection threshold
- Fifteen-minute detection lookback
- MITRE ATT&CK T1110.003 mapping
- Twelve synthetic validation scenarios
- Historical password spray hunting
- Successful authentication correlation
- False-positive and detection limitation analysis

#### Detection Artifacts

- [DET-002 Detection Rule](detections/DET-002-password-spray.kql)
- [Detection Documentation](detections/DET-002-password-spray.md)
- [Validation Query](tests/DET-002-validation.kql)
- [Validation Results](test-results/day09-det002-validation.md)
- [Investigation Report](incident-reports/LAB-INV-009-password-spray-investigation.md)
- [Historical Hunting Query](queries/20-password-spray-hunting.kql)

#### Validation Metrics

| Metric | Result |
|---|---|
| Account threshold | 5 |
| Detection lookback | 15 minutes |
| Synthetic tests designed | 12 |
| Synthetic tests passed | Pending |
| Source IP coverage | Pending |
| Live telemetry validation | Pending |
| Scheduled deployment | Planned Day 12 |

#### Technical Evidence

![DET-002 Detection](screenshots/day-09/06-day09-det002-detection-rule.png)

![Synthetic Validation](screenshots/day-09/07-day09-det002-synthetic-validation.png)

![Historical Hunting](screenshots/day-09/08-day09-historical-password-spray-hunting.png)

![Investigation Report](screenshots/day-09/17-day09-github-investigation-report.png)

### Day 10 - DET-003 Suspicious PowerShell Execution

Developed a Microsoft Sentinel endpoint detection
for suspicious PowerShell command-line behavior
using Sysmon process creation telemetry and KQL.

#### Technical Implementation

- Sysmon Event ID 1 analysis
- PowerShell process identification
- Command-line field extraction
- Suspicious indicator matching
- Case-normalized command-line analysis
- MITRE ATT&CK T1059.001 mapping
- Twelve synthetic validation scenarios
- Controlled positive and negative endpoint tests
- Parent-child process GUID correlation
- Process-level network investigation
- Windows authentication context analysis

#### Detection Artifacts

- [DET-003 Detection](detections/DET-003-suspicious-powershell.kql)
- [Detection Documentation](detections/DET-003-suspicious-powershell.md)
- [Synthetic Validation](test-results/day10-det003-validation.md)
- [Live Validation](test-results/day10-det003-live-validation.md)
- [Investigation Report](incident-reports/LAB-INV-010-powershell-investigation.md)

#### Validation Metrics

| Metric | Result |
|---|---|
| Synthetic Tests Designed | 12 |
| Synthetic Tests Passed | Pending |
| Live Tests Designed | 2 |
| Live Tests Passed | Pending |
| Detection Lookback | 5 minutes |
| Scheduled Deployment | Planned Day 12 |

#### Technical Evidence

![Detection Rule](screenshots/day-10/07-day10-det003-detection-rule.png)

![Synthetic Validation](screenshots/day-10/08-day10-det003-synthetic-validation.png)

![Live Validation](screenshots/day-10/13-day10-det003-live-validation-results.png)

![Process Correlation](screenshots/day-10/15-day10-parent-child-process-correlation.png)

![Investigation Report](screenshots/day-10/18-day10-github-investigation-report.png)

### Day 11 - DET-004 Privileged Group Membership Changes

Developed an identity-focused detection in
Microsoft Sentinel to monitor additions to
selected privileged Windows security groups.

#### Technical Implementation

- Windows Security Event IDs 4728, 4732 and 4756
- SID-based privileged group identification
- Actor and affected account entity extraction
- MITRE ATT&CK T1098.007 mapping
- Twelve synthetic validation scenarios
- Controlled nonprivileged live validation
- Account creation and group membership correlation
- Actor authentication context investigation
- Least-privilege laboratory testing
- Test account and group cleanup

#### Detection Artifacts

- [DET-004 Detection](detections/DET-004-privileged-group-changes.kql)
- [Detection Documentation](detections/DET-004-privileged-group-changes.md)
- [Synthetic Validation](test-results/day11-det004-validation.md)
- [Live Validation](test-results/day11-det004-live-validation.md)
- [Investigation Report](incident-reports/LAB-INV-011-privileged-group-investigation.md)

#### Validation Metrics

| Metric | Result |
|---|---|
| Synthetic Tests Designed | 12 |
| Synthetic Tests Passed | Pending |
| Live Negative Test | Pending |
| Live Privileged Positive Test | Not performed |
| Detection Severity | High |
| Detection Lookback | 5 minutes |
| Scheduled Deployment | Planned Day 12 |

#### Technical Evidence

![Detection Rule](screenshots/day-11/12-day11-det004-detection-rule.png)

![Synthetic Validation](screenshots/day-11/13-day11-det004-synthetic-validation.png)

![Live Validation](screenshots/day-11/15-day11-det004-live-validation-results.png)

![Account Correlation](screenshots/day-11/18-day11-account-group-correlation.png)

![Investigation Report](screenshots/day-11/22-day11-github-investigation-report.png)

### Day 12 - Microsoft Sentinel Analytics Deployment

Configured custom scheduled analytics rules
to transform Windows Security Event and Sysmon
telemetry into actionable security detections.

#### Technical Implementation

- Four custom scheduled analytics rules
- MITRE ATT&CK technique mapping
- Account, host and IP entity mapping
- Custom alert investigation details
- Query frequency and lookback configuration
- Alert thresholds and incident creation
- Analytics health monitoring
- Controlled deployment validation
- ARM template export for detection-as-code

#### Deployment Metrics

| Metric | Actual Result |
|---|---|
| Detection Rules Designed | 4 |
| Scheduled Rules Deployed | Pending |
| Enabled Rules | Pending |
| Deployment Checks Passed | Pending |
| Security Alerts Generated | Pending |
| Incidents Correlated | Pending |
| ARM Templates Exported | Pending |

#### Project Artifacts

- [Deployment Documentation](docs/sentinel-analytics-rules.md)
- [Analytics Rule Templates](analytics-rules/)
- [Detection Source Code](detections/)
- [Deployment Validation](test-results/day12-analytics-deployment-validation.md)
- [Technical Evidence](screenshots/day-12/)

#### Technical Screenshots

![Four Active Rules](screenshots/day-12/27-day12-four-active-analytics-rules.png)

![Entity Mapping](screenshots/day-12/24-day12-det004-entity-mapping.png)

![Analytics Health](screenshots/day-12/28-day12-analytics-rule-health.png)

![Alert Incident Correlation](screenshots/day-12/34-day12-alert-incident-correlation.png)

![Analytics Templates](screenshots/day-12/40-day12-github-analytics-rule-library.png)


### Day 13 - End-to-End Detection Validation

Evaluated the complete Microsoft Sentinel
detection pipeline from endpoint telemetry
generation to scheduled security alert creation
and incident correlation.

#### Technical Implementation

- Detection logic regression testing
- Windows authentication telemetry analysis
- Controlled PowerShell positive and negative tests
- Sysmon process creation validation
- Scheduled analytics alert verification
- Analytics rule health monitoring
- Alert-to-incident correlation
- Telemetry ingestion latency assessment
- End-to-end detection performance measurement

#### Validation Metrics

| Metric | Actual Result |
|---|---|
| Scheduled Detection Rules | 4 |
| Validation Checks | 19 |
| Validation Checks Passed | Pending |
| Positive PowerShell Test | Pending |
| Negative PowerShell Test | Pending |
| Unique Security Alerts | Pending |
| Incident Correlation | Pending |
| Event-to-Alert Latency | Pending |

#### Technical Documentation

- [Day 13 Technical Report](docs/day13-end-to-end-detection-validation.md)
- [Phase 1 Validation Report](test-results/phase-1-validation.md)
- [KQL Query Library](queries/)
- [Detection Test Library](tests/)
- [Day 13 Evidence](screenshots/day-13/)

#### Technical Evidence

![DET-003 Validation](screenshots/day-13/15-day13-det003-end-to-end-validation.png)

![Security Alert](screenshots/day-13/20-day13-det003-alert-details.png)

![Detection Alert Counts](screenshots/day-13/23-day13-detection-alert-counts.png)

![Analytics Health](screenshots/day-13/26-day13-analytics-rule-health.png)

![Incident Correlation](screenshots/day-13/30-day13-alert-incident-correlation.png)


## Week 2 - Detection Engineering and Incident Response

### Project Overview

Week 2 focused on designing, testing, deploying
and investigating custom Microsoft Sentinel
detections using Windows Security Events,
Sysmon telemetry and KQL.

### Detection Library

| Detection | Description | MITRE ATT&CK |
|---|---|---|
| DET-001 | Repeated Failed Windows Logons | T1110.001 |
| DET-002 | Windows Password Spraying | T1110.003 |
| DET-003 | Suspicious PowerShell Execution | T1059.001 |
| DET-004 | Privileged Group Membership Changes | T1098.007 |

### Technical Accomplishments

- Version-controlled KQL detection development
- Positive and negative regression testing
- Scheduled analytics rule deployment
- Security alert validation
- Incident triage and investigation
- Process and authentication correlation
- Incident timeline reconstruction
- MITRE ATT&CK coverage mapping
- Incident classification and response
- Telemetry ingestion performance analysis

### Validation Metrics

| Metric | Actual Result |
|---|---|
| Custom Detection Rules | Pending |
| Scheduled Analytics Enabled | Pending |
| Synthetic Tests Passed | Pending |
| Live Positive Alerts Verified | Pending |
| Unique Security Alerts | Pending |
| Incidents Investigated | Pending |
| Incident Classification | Pending |
| Week 2 Validation Checks Passed | Pending / 25 |

### Technical Documentation

- [Detection Library](detections/)
- [KQL Query Library](queries/)
- [MITRE ATT&CK Coverage](docs/mitre-attack-coverage.md)
- [Week 2 Validation Report](docs/week-02-validation-report.md)
- [INC-001 Investigation](incident-reports/INC-001-powershell-investigation.md)
- [Day 14 Technical Evidence](screenshots/day-14/)

### Technical Evidence

![Incident Overview](screenshots/day-14/06-day14-incident-overview.png)

![PowerShell Investigation](screenshots/day-14/10-day14-powershell-process-investigation.png)

![Incident Timeline](screenshots/day-14/19-day14-unified-incident-timeline.png)

![Incident Closure](screenshots/day-14/23-day14-incident-closure-validation.png)

### Next Milestone

Week 3 - Advanced KQL, Threat Hunting and
Multi-Event Correlation.












## Author

Aziz Ahmed Kamara

Cybersecurity | Detection Engineering | Cloud Security

[LinkedIn](https://www.linkedin.com/in/azizkamara1/)
