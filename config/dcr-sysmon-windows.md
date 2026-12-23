
# Sysmon Data Collection Rule

## Configuration

- Name: DCR-Sysmon-Windows
- Resource Group: RG-SOC-LAB
- Platform: Windows
- Associated VM: SOC-DC01
- Agent: Azure Monitor Agent
- Data Source: Windows Event Logs
- Destination Type: Azure Monitor Logs
- Destination Workspace: LAW-SOC
- Destination Table: Event

## XPath Configuration

Microsoft-Windows-Sysmon/Operational!*

## Telemetry Coverage

| Event ID | Description |
|---|---|
| 1 | Process Creation |
| 3 | Network Connection |
| 4 | Service State Change |
| 11 | File Creation |
| 16 | Configuration Change |
| 22 | DNS Query |

## Detection Engineering Use Cases

- Suspicious PowerShell execution
- Parent-child process relationships
- Network connection investigations
- DNS threat hunting
- File creation monitoring

## Validation

[Sysmon Ingestion Query](../queries/day04-sysmon-ingestion.kql)

[Sysmon Process Validation](../queries/day04-sysmon-process-validation.kql)

[Day 04 Evidence](../screenshots/day-04/)

## Limitations

Telemetry volume depends on the Sysmon configuration.
Broad collection may increase ingestion costs.

## Status

Pending verification against live laboratory telemetry.
