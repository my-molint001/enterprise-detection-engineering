# Day 03 — Sysmon Validation Report

## Objective
Validate local Sysmon endpoint telemetry on SOC-DC01.

## Actual Results
- Event types evaluated: 6
- Event types observed: 6
- Event types not observed: 0
- Reported query errors: 0
- Observed event-type coverage: 100%

The results refer to the December 20–21, 2026
VM-local validation sample and are based on the
original PowerShell screenshot, not a new test run.

[Detailed event counts](../docs/sysmon-validation.md#4-sysmon-event-coverage)
[Original validation evidence](../screenshots/day-03/14-sysmon-csv-validation-report.png.png)
[Validation script](../scripts/validate-sysmon-events.ps1)

## Limitations
Endpoint-only evidence. Centralized telemetry, scheduled
detection, alert generation and incident creation must
be validated separately.

## Conclusion
All six assessed event types were observed locally.
