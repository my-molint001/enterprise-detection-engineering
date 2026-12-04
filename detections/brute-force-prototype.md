
# DET-001 - Brute Force Detection Prototype

## Objective

Develop and validate a KQL-based detection
prototype for repeated Windows authentication
failures using Event ID 4625.

## Detection Information

| Property | Value |
|---|---|
| Detection ID | DET-001 |
| Detection Name | Repeated Failed Windows Logons |
| Data Source | Windows Security Events |
| Data Table | SecurityEvent |
| Event ID | 4625 |
| Initial Threshold | 5 failures |
| Time Window | 5 minutes |
| Proposed Severity | Medium |
| MITRE ATT&CK | T1110.001 |
| Deployment Status | Prototype |

## Detection Hypothesis

Five or more failed authentication attempts
against the same account and computer within
five minutes may indicate password guessing
or abnormal authentication activity.

## Detection Logic

[Brute Force KQL Prototype](DET-001-brute-force-prototype.kql)

The query filters Windows Event ID 4625,
groups authentication failures by account,
computer and five-minute interval, and
returns records meeting the threshold.

## Test Cases

| Test ID | Scenario | Expected | Actual | Status |
|---|---|---|---|---|
| TC-001 | 6 failures | Match | Pending | Pending |
| TC-002 | 2 failures | No match | Pending | Pending |
| TC-003 | 4 failures | No match | Pending | Pending |
| TC-004 | 5 failures | Match | Pending | Pending |
| TC-005 | 6 failures | Match | Pending | Pending |

## Test Queries

- [Positive Test](../tests/DET-001-positive-test.kql)
- [Negative Test](../tests/DET-001-negative-test.kql)
- [Boundary Test](../tests/DET-001-boundary-test.kql)

## Potential False Positives

- Expired service account passwords
- Incorrect user credentials
- Misconfigured applications
- Scheduled task authentication failures
- Cached invalid credentials
- Authorized security testing

## Detection Limitations

- Fixed time bins may split authentication bursts.
- Distributed attacks may evade the threshold.
- Low-and-slow attacks may not trigger the rule.
- Missing source IP addresses limit attribution.
- Synthetic tests do not validate live alert delivery.
- Authentication failures do not prove compromise.

## MITRE ATT&CK Mapping

- Tactic: Credential Access
- Technique: T1110 - Brute Force
- Sub-technique: T1110.001 - Password Guessing

## Deliverables

- Detection hypothesis
- KQL detection prototype
- Positive test query
- Negative test query
- Boundary test query
- False-positive analysis
- [Screenshot Evidence](../screenshots/detection-prototypes/)

## Validation Status

- [ ] Authentication events analyzed
- [ ] Detection hypothesis documented
- [ ] KQL detection prototype developed
- [ ] Positive test passed
- [ ] Negative test passed
- [ ] Boundary tests passed
- [ ] False positives documented
- [ ] Detection limitations documented
- [ ] MITRE ATT&CK mapping completed
- [ ] Screenshot evidence published

## References

- https://attack.mitre.org/techniques/T1110/001/
- https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4625

---

**Project:** Enterprise Detection Engineering Lab

**Phase:** Week 1 - Day 6

**Status:** Detection Prototype
