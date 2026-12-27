# Week 01 — SIEM Performance Scorecard

Workspace: LAW-SOC
Host: SOC-DC01
Sample window: [Actual UTC start/end, 24 hours]

## Measured Results

| Metric | Windows Security | Sysmon |
|---|---:|---:|
| Total Events | [Actual] | [Actual] |
| Delay Samples | [Actual] | [Actual] |
| Average Delay (seconds) | [Actual] | [Actual] |
| Median Delay (seconds) | [Actual] | [Actual] |
| P95 Delay (seconds) | [Actual] | [Actual] |
| Maximum Delay (seconds) | [Actual] | [Actual] |
| Negative Delay Events | [Actual] | [Actual] |
| Billable Volume (MB) | [Actual] | [Actual] |

## Evidence
- [Performance KQL](../queries/18-ingestion-performance.kql)
- [Volume KQL](../queries/day07-billable-ingestion-volume.kql)
- [Original performance capture](../screenshots/day-07/05-ingestion-performance.png)

## Findings
The original screenshot used ambiguous source labels.
The revised query explicitly identifies each log source.

## Limitations
Ingestion delay is not alert generation time, MTTD or
MTTR. Billable ingestion volume is not an Azure invoice.

## Next Steps
Measure latency specifically for SecurityEvent 4625
and Sysmon Event 1 before tuning scheduled rules.
