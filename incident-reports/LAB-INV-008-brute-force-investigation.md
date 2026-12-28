# LAB-INV-008 — Windows Authentication Investigation

## Investigation Information
- Analyst: Aziz Ahmed Kamara
- Detection: DET-001
- SIEM: Microsoft Sentinel
- Workspace: LAW-SOC
- Host: SOC-DC01
- Investigation date: [Actual date]
- Status: [Actual investigation status]

## Executive Summary
This authorized laboratory investigation evaluates
failed Windows logons and potential password guessing
using SecurityEvent telemetry and DET-001.

## Observed Evidence

| Evidence | Actual result |
|---|---|
| Target account | [Account] |
| Target domain | [Domain] |
| Target computer | [Computer] |
| Failed attempts | [Actual count] |
| First failure UTC | [Time] |
| Last failure UTC | [Time] |
| Source IP | [Observed or unavailable] |
| Logon type | [Value] |
| Failure status/substatus | [Values] |
| Successful logon afterward | [Actual result] |
| DET-001 threshold met | Yes  |

## Investigation Timeline
[Record the relevant UTC event timestamps.]

## Findings and Classification
[Describe the observed activity and whether it is
consistent with authorized testing, benign activity,
suspicious activity or insufficient evidence.]

## MITRE ATT&CK
T1110.001 — Password Guessing

## Response
[Record the actual investigation actions taken.]

## Conclusion
[Summarize findings and limitations.]

## Supporting Evidence
- [DET-001 query](../detections/DET-001-brute-force.kql)
- [Historical validation](../queries/day08-det001-historical-validation.kql)
- [Authentication correlation](../queries/19-failed-then-successful-logons.kql)
- [Synthetic validation](../test-results/day08-det001-validation.md)
