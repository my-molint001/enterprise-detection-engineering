# Microsoft Sentinel Scheduled Analytics Rules

## Overview

This directory contains Microsoft Sentinel
scheduled analytics rule configurations for
the Enterprise Detection Engineering project.

Author: Aziz Ahmed Kamara

Workspace: LAW-SOC

## Detection Inventory

| ID | Detection | Severity | Frequency | Lookback |
|---|---|---|---|---|
| DET-001 | Repeated Failed Windows Logons | Medium | 5m | 5m |
| DET-002 | Windows Password Spraying | Medium | 5m | 15m |
| DET-003 | Suspicious PowerShell Execution | Medium | 5m | 5m |
| DET-004 | Privileged Group Membership Changes | High | 5m | 5m |

## Deployment Templates

- [DET-001 ARM Template](DET-001.json)
- [DET-002 ARM Template](DET-002.json)
- [DET-003 ARM Template](DET-003.json)
- [DET-004 ARM Template](DET-004.json)

## Detection Configuration

- Scheduled query execution
- MITRE ATT&CK technique mapping
- Account, host and IP entity mapping
- Custom alert details
- Alert generation thresholds
- Incident creation configuration

## Validation

- [Deployment Validation Report](../test-results/day12-analytics-deployment-validation.md)
- [Analytics Health Query](../queries/day12-analytics-rule-health.kql)
- [Security Alert Validation](../queries/day12-security-alert-validation.kql)
- [Alert Incident Correlation](../queries/day12-alert-incident-correlation.kql)

## Deployment Considerations

Review environment-specific parameters before
importing the ARM templates into another
Microsoft Sentinel workspace.

Validate telemetry availability, permissions,
entity mappings, ingestion latency and
detection behavior after deployment.

## Limitations

- Initial detection thresholds require tuning.
- Overlapping windows may produce duplicate alerts.
- Automated containment is not configured.
- Live privileged positive testing was not performed.
- Exported templates require independent import testing.

## Evidence

[Day 12 Technical Evidence](../screenshots/day-12/)
