
# Author: Aziz Ahmed Kamara
# Project: Enterprise Detection Engineering
# Phase: Week 1 - Day 3
# Purpose: Validate Sysmon event coverage

$LogName = "Microsoft-Windows-Sysmon/Operational"
$OutputFolder = "C:\SOC-Lab"

New-Item -Path $OutputFolder `
    -ItemType Directory -Force | Out-Null

$EventMap = [ordered]@{
    1  = "Process Creation"
    3  = "Network Connection"
    4  = "Sysmon Service State Change"
    11 = "File Creation"
    16 = "Sysmon Configuration Change"
    22 = "DNS Query"
}

$EndTime = Get-Date
$StartTime = $EndTime.AddHours(-24)

Write-Host "SYSMON TELEMETRY VALIDATION" `
    -ForegroundColor Cyan

Write-Host "Computer: $env:COMPUTERNAME"
Write-Host "Start Time: $StartTime"
Write-Host "End Time: $EndTime"

$Results = foreach ($EventID in $EventMap.Keys) {

    $EventCount = 0
    $Status = "Not Observed"

    try {

        $Events = @(Get-WinEvent -FilterHashtable @{
            LogName = $LogName
            Id = [int]$EventID
            StartTime = $StartTime
            EndTime = $EndTime
        } -ErrorAction Stop)

        $EventCount = $Events.Count

        if ($EventCount -gt 0) {
            $Status = "Observed"
        }

    }
    catch {

        if ($_.FullyQualifiedErrorId -notlike
            "NoMatchingEventsFound*") {

            $Status = "Query Error"
            $EventCount = $null

            Write-Warning "Event ${EventID}: $($_.Exception.Message)"
        }
    }

    [PSCustomObject]@{
        Computer = $env:COMPUTERNAME
        EventID = $EventID
        Description = $EventMap[[object]$EventID]
        EventCount = $EventCount
        Status = $Status
    }
}

$Results | Format-Table -AutoSize

$ReportPath = Join-Path `
    $OutputFolder "day03-sysmon-coverage.csv"

$Results | Export-Csv `
    -Path $ReportPath `
    -NoTypeInformation `
    -Encoding UTF8

Write-Host ""
Write-Host "VALIDATION SUMMARY" -ForegroundColor Cyan

Write-Host "Event types checked: $($Results.Count)"

Write-Host "Observed: $(@(
    $Results | Where-Object Status -eq 'Observed'
).Count)"

Write-Host "Not observed: $(@(
    $Results | Where-Object Status -eq 'Not Observed'
).Count)"

Write-Host "Query errors: $(@(
    $Results | Where-Object Status -eq 'Query Error'
).Count)"

Write-Host "Report saved to: $ReportPath"
