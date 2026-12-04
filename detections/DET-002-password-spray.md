
# DET-002 - Potential Windows Password Spraying

## Objective

Identify authentication failures targeting
multiple accounts from a common source IP.

## Detection Configuration

| Property | Value |
|---|---|
| Detection ID | DET-002 |
| Data Table | SecurityEvent |
| Event ID | 4625 |
| Threshold | 5 distinct accounts |
| Detection Window | 15 minutes |
| Severity | Medium |
| MITRE ATT&CK | T1110.003 |
| Status | Pending deployment |

## Detection Hypothesis

Authentication failures targeting multiple
accounts from a common source may indicate
password spraying.

## Detection Logic

[KQL Detection Rule](DET-002-password-spray.kql)

## Test Results

| Scenario | Expected | Actual | Status |
|---|---|---|---|
| 6 distinct accounts | Match | Pending | Pending |
| 2 distinct accounts | No match | Pending | Pending |
| 20 failures against 1 account | No match | Pending | Pending |

## Potential False Positives

- Shared authentication gateways
- NAT devices
- Misconfigured identity applications
- Authorized security testing

## Detection Limitations

Missing source IP addresses reduce coverage.
Distributed sources and slow authentication
attempts may evade the initial threshold.

## Investigation Procedure

- Identify the source IP address.
- Review targeted accounts.
- Examine authentication failure codes.
- Check subsequent successful logons.
- Investigate source infrastructure.
- Determine whether activity was authorized.

## Validation Status

- [ ] Detection query developed
- [ ] Positive test passed
- [ ] Negative test passed
- [ ] Distinct-account logic validated
- [ ] False positives documented
- [ ] MITRE ATT&CK mapping completed
- [ ] Screenshot evidence published
- [ ] Analytics rule deployed
- [ ] Live alert generation verified
