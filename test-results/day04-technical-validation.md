# Day 04 — Centralized Telemetry Technical Validation

## Objective
Verify centralized Windows Security and Sysmon collection
through Azure Monitor Agent and Data Collection Rules.

## Environment
- Host: SOC-DC01
- Workspace: LAW-SOC
- Windows Security table: SecurityEvent
- Sysmon table: Event
- Agent health: Heartbeat

## Historical Evidence
- 117 heartbeats in the Day 4 capture.
- Windows Security Event ID 4688 observed.
- Sysmon Event ID 1: 835 records.
- Sysmon Event ID 3: network telemetry observed.
- Windows and Sysmon rows displayed together.

## Validation Status
Core centralized telemetry observed.
Current rule association verification, controlled
marker tests and individual KQL regression results
must be documented separately.

## Technical Reports
- [Detailed telemetry checkpoint](../docs/telemetry-checkpoint.md)
- [KQL Regression Testing](day04-kql-regression-testing.md)
- [Ingestion Performance](day04-ingestion-performance.md)
- [Day 4 screenshots](../screenshots/day-04/)

## Limitations
Workspace telemetry does not prove that every endpoint
record was collected, nor that scheduled detections,
alerts or incidents were generated.

## Conclusion
Historical evidence establishes that both Windows
Security and Sysmon telemetry reached the lab workspace.
