
# LAB-INV-011 - Privileged Group Membership Investigation

## 1. Investigation Information

| Attribute | Details |
|---|---|
| Investigation ID | LAB-INV-011 |
| Analyst | Aziz Ahmed Kamara |
| Detection ID | DET-004 |
| Detection Name | Privileged Group Membership Changes |
| Environment | Authorized Azure SOC Laboratory |
| SIEM | Microsoft Sentinel |
| Workspace | LAW-SOC |
| Endpoint | SOC-DC01 |
| Detection Severity | High |
| MITRE ATT&CK | T1098.007 |
| Investigation Date | [Actual date] |
| Status | Pending |

## 2. Executive Summary

This investigation evaluates Windows security
group membership changes using Microsoft
Sentinel and Windows Security Event telemetry.

DET-004 was designed to identify additions
to selected privileged security groups.

Synthetic privileged group scenarios and
a controlled nonprivileged live membership
change were used to evaluate detection logic
and identity security investigation procedures.

No live privileged access grant was required.

## 3. Observed Evidence

| Evidence Field | Actual Observation |
|---|---|
| Computer | Pending |
| Event ID | Pending |
| Actor Account | Pending |
| Actor SID | Pending |
| Affected Account | Pending |
| Member SID | Pending |
| Modified Group | Pending |
| Group SID | Pending |
| Group Scope | Pending |
| Event Timestamp UTC | Pending |
| Account Creation Time | Pending |
| Authentication Context | Pending |
| Privileged Group Match | Pending |
| Authorization | Pending |
| Cleanup Verification | Pending |

## 4. Investigation Timeline

| Timestamp UTC | Activity | Observation |
|---|---|---|
| Pending | Test account creation | Event 4720 |
| Pending | Test group membership addition | Event 4728 or 4732 |
| Pending | Centralized log ingestion | LAW-SOC |
| Pending | Detection evaluation | Pending |
| Pending | Account and group correlation | Pending |
| Pending | Membership removal | Pending |
| Pending | Test account deletion | Event 4726 |

## 5. Investigation Methodology

1. Verified Windows Security Group Management auditing.
2. Reviewed group membership event coverage.
3. Created a disabled disposable laboratory account.
4. Added the account to a nonprivileged test group.
5. Verified the resulting Windows Security Event.
6. Located the event in Microsoft Sentinel.
7. Evaluated DET-004 detection behavior.
8. Correlated account creation and group membership.
9. Reviewed actor authentication context.
10. Verified authorization and cleaned up test resources.

## 6. Detection Validation

| Metric | Actual Result |
|---|---|
| Synthetic Tests Designed | 12 |
| Synthetic Tests Passed | Pending |
| Synthetic Tests Failed | Pending |
| Synthetic Pass Rate | Pending |
| Live Negative Test | Pending |
| Live Privileged Positive Test | Not performed |
| Scheduled Analytics Deployment | Pending |

## 7. Analysis

[Describe the actual actor, affected account,
modified group, SID, event timestamp,
account creation correlation and authentication
context.]

## 8. MITRE ATT&CK Mapping

T1098.007 - Additional Local or Domain Groups.

This technique describes the security behavior
addressed by DET-004. The authorized
nonprivileged test does not establish that
privilege escalation occurred.

## 9. Classification

**Classification: Expected Negative — Authorized Laboratory Activity**

The observed security group membership change involved a controlled addition of a disposable laboratory account to the nonprivileged DET004-Lab-Users security group.
The group security identifier did not match any of the selected privileged group identifiers monitored by DET-004. The detection therefore correctly excluded the authorized membership change.
The activity was classified as an expected negative validation event rather than a confirmed privilege escalation incident. Privileged group positive detection behavior was evaluated separately using synthetic test scenarios.

## 10. Response

The Windows security group membership event was reviewed in Microsoft Sentinel to identify the account performing the change, the affected account, the modified security group and the associated security identifiers.
Account creation and group membership telemetry were correlated using the affected account's SID. Relevant authentication and privileged logon context were reviewed, and the membership change was verified as part of an authorized laboratory validation exercise.
No emergency containment was required. The disposable test account was removed from the nonprivileged group, and the temporary account and group were deleted as part of laboratory cleanup.
Investigation findings, detection validation results and supporting technical evidence were documented in the GitHub portfolio. Scheduled analytics deployment and end-to-end alert validation remain subsequent project milestones.

## 11. Conclusion

The DET-004 investigation demonstrated how Windows Security Event telemetry and Microsoft Sentinel can be used to monitor security group membership changes, distinguish actor and affected account identities, and correlate account management activity using security identifiers.
Synthetic validation results: 12/12.
Live negative validation result: Pass.
Live privileged group positive testing was not performed. The investigation evaluated controlled laboratory activity rather than a confirmed production security incident. Scheduled analytics deployment and alert generation remain separate validation milestones.

## 12. Recommendations

- Monitor privileged group membership changes.
- Verify administrative access approvals.
- Review privileged account assignments regularly.
- Implement least-privilege access controls.
- Correlate account creation and privilege changes.
- Expand the privileged group inventory.
- Validate scheduled alert and incident generation.

## 13. Limitations

- Privileged positive scenarios were synthetic.
- Live testing used a nonprivileged group.
- Group membership changes alone do not prove
  malicious activity.
- Detection coverage is limited to selected SIDs.
- Authentication context is not definitive
  session-level attribution.

## 14. Supporting Evidence

- [Detection Rule](../detections/DET-004-privileged-group-changes.kql)
- [Detection Documentation](../detections/DET-004-privileged-group-changes.md)
- [Synthetic Validation](../test-results/day11-det004-validation.md)
- [Live Validation](../test-results/day11-det004-live-validation.md)
- [Group Investigation](../queries/day11-group-membership-investigation.kql)
- [Account Correlation](../queries/day11-account-group-correlation.kql)
- [Cleanup Validation](../queries/day11-test-account-cleanup-validation.kql)
- [Screenshots](../screenshots/day-11/)
