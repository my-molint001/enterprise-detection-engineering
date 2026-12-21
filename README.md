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
| DET-001 | Brute Force Authentication | T1110.001 | Planned |
| DET-002 | Password Spraying | T1110.003 | Planned |
| DET-003 | Suspicious PowerShell | T1059.001 | Planned |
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

![Process Creation](screenshots/day-03/07-sysmon-event01-process-creation.png)

### Network Connection Monitoring

![Network Monitoring](screenshots/day-03/08-sysmon-event03-network-connection.png)

### Suspicious PowerShell Analysis

![PowerShell Analysis](screenshots/day-03/12-sysmon-suspicious-powershell.png)

### Automated Telemetry Validation

![Sysmon Coverage](screenshots/day-03/13-sysmon-event-coverage.png)

### Centralized Ingestion Status

Pending Day 4 Azure Monitor Agent and Data Collection
Rule validation.


## Author

Aziz Ahmed Kamara

Cybersecurity | Detection Engineering | Cloud Security

[LinkedIn](https://www.linkedin.com/in/azizkamara1/)
