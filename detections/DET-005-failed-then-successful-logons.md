# DET-005 — Failed Logons Followed by Successful Authentication

## Detection objective
Identify at least five failed Windows logons followed by a successful logon for the same normalized account and computer within 15 minutes.

- Data source: SecurityEvent
- Event IDs: 4625, 4624
- Severity: High
- MITRE ATT&CK: T1110.001; T1078 as related context
- Correlation window: 15 minutes
- Scheduled frequency: 5 minutes
- Query lookback: 45 minutes
- Status: Testing; scheduled alert validation pending

## False positives and limitations
Legitimate password mistakes followed by success, automated service authentication, and overlapping query windows may produce matches or duplicate alerts. Missing or late-arriving data can reduce coverage. A match does not prove account compromise.

## Artifacts
- [Detection KQL](DET-005-failed-then-successful-logons.kql)
- [Synthetic tests](../tests/DET-005-validation.kql)
- [Validation report](../test-results/day15-det005-validation.md)
