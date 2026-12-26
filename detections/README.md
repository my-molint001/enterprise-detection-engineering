
# Enterprise Detection Engineering Library

## Overview

This directory contains MITRE ATT&CK-aligned
detection logic developed for Microsoft Sentinel.

## Detection Inventory

| ID | Detection | MITRE ATT&CK | Severity | Status |
|---|---|---|---|---|
| DET-001 | Repeated Failed Windows Logons | T1110.001 | Medium | Prototype |
| DET-002 | Windows Password Spraying | T1110.003 | Medium | Planned |
| DET-003 | Suspicious PowerShell Execution | T1059.001 | Medium | Planned |
| DET-004 | Privileged Group Membership Changes | T1098 | High | Planned |

## DET-001 - Brute Force

- [Detection Logic](DET-001-brute-force-prototype.kql)
- [Technical Documentation](brute-force-prototype.md)
- [Boundary Tests](../tests/DET-001-boundary-test.kql)
- [Event-Level Tests](../tests/DET-001-event-level-test.kql)

## Detection Development Lifecycle

1. Define detection requirements.
2. Identify required telemetry.
3. Develop KQL detection logic.
4. Perform positive and negative testing.
5. Validate threshold boundaries.
6. Review false positives.
7. Deploy scheduled analytics rules.
8. Validate alerts and incidents.
9. Tune and maintain detections.

## Status Definitions

- Planned: Detection requirements identified.
- Prototype: Initial detection logic developed.
- Tested: Defined validation tests completed.
- Deployed: Analytics rule enabled.
- Validated: End-to-end alert generation verified.
