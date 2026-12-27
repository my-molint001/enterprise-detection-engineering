# Day 04 — Ingestion Performance Report

## Objective
Measure historical security telemetry ingestion delay
and billable data volume in LAW-SOC.

## Measured Results

These values are transcribed from Day 4 screenshots
28 and 29, each showing a trailing 24-hour selection.

| Metric | Windows Security | Sysmon |
|---|---:|---:|
| Rows with ingestion time | 1618 | 8872 |
| Average delay (seconds) | 3227.09 | 1825.33 |
| P95 delay (seconds) | 678 | 2962 |
| Maximum delay (seconds) | 76028 | 76014 |
| Billable volume (MB) | 1.533 | 21.985 |

The volume screenshot was taken separately; its
time window may not be identical to the latency run.

## Evidence
- [Ingestion latency screenshot](../screenshots/day-04/28-ingestion-latency-measurement.png)
- [Billable volume screenshot](../screenshots/day-04/29-billable-telemetry-volume.png)
- [Latency KQL](../queries/day04-ingestion-latency.kql)
- [Billable volume KQL](../queries/day04-billable-data-volume.kql)

## Findings
Sysmon P95 was about 49 minutes and Windows Security
P95 was about 11 minutes in the historical captures.
These results warrant further latency measurements
before choosing scheduled detection lookback periods.

## Limitations
Measurements represent captured telemetry, not
ongoing performance, detection response time,
or an Azure bill. The cause of delay is unverified.

## Next Steps
Measure Event ID 4625 and Sysmon Event ID 1 separately
during a steady-state VM session.
