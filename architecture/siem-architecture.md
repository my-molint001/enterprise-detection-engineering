
# Enterprise SIEM Architecture

## 1. Objective

Design a centralized security monitoring architecture
using Microsoft Azure and Microsoft Sentinel.

The architecture supports Windows security monitoring,
endpoint telemetry collection, detection engineering
and incident investigation.

## 2. Architecture Diagram

```mermaid
flowchart TD
    subgraph Azure["Microsoft Azure - RG-SOC-LAB"]
        subgraph VNET["SOC-VNET - 10.0.0.0/16"]
            subgraph Management["Management - 10.0.1.0/24"]
                VM["SOC-DC01 - Windows Server 2025"]
                Security["Windows Security Events"]
                Sysmon["Sysmon Operational Events"]
                AMA["Azure Monitor Agent"]

                VM --> Security
                VM --> Sysmon
                Security --> AMA
                Sysmon --> AMA
            end

            Production["Production - 10.0.2.0/24"]
            DMZ["DMZ - 10.0.3.0/24"]
        end

        AMA --> LAW["LAW-SOC - Log Analytics"]
        LAW --> Sentinel["Microsoft Sentinel"]
    end

    DCR1["DCR-Security-Windows"] -.-> AMA
    DCR2["DCR-Sysmon-Windows"] -.-> AMA

    Sentinel --> KQL["KQL Analytics Rules"]
    KQL --> Alerts["Security Alerts"]
    Alerts --> Incidents["Security Incidents"]
    Incidents --> Analyst["SOC Analyst Investigation"]
```

## Centralized Security Telemetry Architecture

```mermaid
flowchart TD

    subgraph Azure["Azure - RG-SOC-LAB"]

        subgraph VM["SOC-DC01 - Windows Server 2025"]
            W["Windows Security Events"]
            S["Sysmon Operational Logs"]
            A["Azure Monitor Agent"]

            W --> A
            S --> A
        end

        D1["DCR-Security-Windows"]
        D2["DCR-Sysmon-Windows"]

        D1 -. Collection Policy .-> A
        D2 -. Collection Policy .-> A

        subgraph LAW["LAW-SOC - Log Analytics"]
            T1["SecurityEvent Table"]
            T2["Event Table"]
            T3["Heartbeat Table"]
        end

        A --> T1
        A --> T2
        A --> T3

        T1 --> MS["Microsoft Sentinel"]
        T2 --> MS
        T3 --> MS

        MS --> KQL["KQL Query Library"]
        KQL --> DET["Future Analytics Rules"]
        DET --> INC["Security Incidents"]
    end

    KQL --> G["GitHub Portfolio"]
    INC --> IR["Incident Investigation"]
```


## 3. Infrastructure Components

| Component | Configuration | Purpose |
|---|---|---|
| Resource Group | RG-SOC-LAB | Resource organization |
| Virtual Network | SOC-VNET | Network isolation |
| Management Subnet | 10.0.1.0/24 | Management workloads |
| Production Subnet | 10.0.2.0/24 | Future workloads |
| DMZ Subnet | 10.0.3.0/24 | Future isolated workloads |
| Windows VM | SOC-DC01 | Security telemetry source |
| NSG | Management-NSG | Network access control |
| Log Analytics | LAW-SOC | Centralized log storage |
| Microsoft Sentinel | LAW-SOC | Security analytics |

## 4. Planned Telemetry Sources

| Source | Destination Table |
|---|---|
| Windows Security Events | SecurityEvent |
| Sysmon Operational Events | Event |
| Azure Monitor Agent | Heartbeat |

## 5. Security Controls

- Restricted administrative access.
- Network segmentation.
- Network Security Groups.
- Centralized security logging.
- Azure managed identity.
- Cost monitoring and budget alerts.

## 6. Implementation Status

Day 1 focuses on deploying the foundational Azure
infrastructure.

Sysmon, Azure Monitor Agent, Data Collection Rules
and analytics rules will be configured and validated
during subsequent project phases.

## 7. Infrastructure Evidence

[View Day 1 Screenshots](../screenshots/day-01/)

## 8. Author

Aziz Ahmed Kamara
