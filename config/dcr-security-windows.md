
# Windows Security Data Collection Rule

## Configuration

- Name: DCR-Security-Windows
- Resource Group: RG-SOC-LAB
- Platform: Windows
- Associated VM: SOC-DC01
- Agent: Azure Monitor Agent
- Connector: Windows Security Events via AMA
- Destination Workspace: LAW-SOC
- Destination Table: SecurityEvent

## Collection Method

Custom XPath filtering.

## XPath

Security!*[System[(EventID=4624 or EventID=4625 or EventID=4672 or EventID=4688 or EventID=4698 or EventID=4719 or EventID=4720 or EventID=4726 or EventID=4728 or EventID=4732 or EventID=4740 or EventID=4756 or EventID=1102)]]

## Detection Engineering Use Cases

- Brute force detection
- Password spray detection
- Privileged account monitoring
- Process execution monitoring
- Account creation monitoring
- Privileged group membership changes
- Scheduled task creation
- Security log clearing

## Validation

[Security Event Ingestion Query](../queries/day04-security-event-ingestion.kql)

[Day 04 Evidence](../screenshots/day-04/)

## Status

Pending verification against live laboratory telemetry.
