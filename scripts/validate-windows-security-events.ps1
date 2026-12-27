
# Author: Aziz Ahmed Kamara
# Project: Enterprise Detection Engineering
# Phase: Week 1 - Day 2
# Purpose: Validate Windows Security Event coverage

$ErrorActionPreference = "Stop"

$OutputFolder = "C:\SOC-Lab"

New-Item -Path $OutputFolder `
    -ItemType Directory -Force | Out-Null

$EventMap = [ordered]@{
    4624 = "Successful Logon"
    4625 = "Failed Logon"
    4672 = "Special Privileges"
    4688 = "Process Creation"
    4698 = "Scheduled Task Creation"
    4719 = "Audit Policy Change"
    4720 = "Account Creation"
    4726 = "Account Deletion"
    4728 = "Global Group Addition"
    4732 = "Local Group Addition"
    4740 = "Account Lockout"
    4756 = "Universal Group Addition"
    1102 = "Security Log Cleared"
}

$StartTime = (Get-Date).AddHours(-24)

Write-Host ""
Write-Host "WINDOWS SECURITY EVENT VALIDATION" -ForegroundColor Cyan
Write-Host "Computer: $env:COMPUTERNAME"
Write-Host "Start Time: $StartTime"
Write-Host "End Time: $(Get-Date)"
Write-Host ""

$Results = foreach ($EventID in $EventMap.Keys) {

    $EventCount = 0
    $Status = "Not Observed"

    try {
        $Events = @(Get-WinEvent -FilterHashtable @{
            LogName = "Security"
            Id = [int]$EventID
            StartTime = $StartTime
        } -ErrorAction Stop)

        $EventCount = $Events.Count

        if ($EventCount -gt 0) {
            $Status = "Observed"
        }
    }
    catch {
        if ($_.FullyQualifiedErrorId -notlike "NoMatchingEventsFound*") {
            $Status = "Query Error"
            $EventCount = $null
            Write-Warning "Event ${EventID}: $($_.Exception.Message)"
        }
    }

    [PSCustomObject]@{
        Computer = $env:COMPUTERNAME
        EventID = $EventID
        Description = $EventMap[[object][$EventID]
        EventCount = $EventCount
        Status = $Status
    }
}

$Results | Format-Table -AutoSize

$ReportPath = Join-Path $OutputFolder "day02-event-coverage.csv"

$Results | Export-Csv `
    -Path $ReportPath `
    -NoTypeInformation `
    -Encoding UTF8

$Observed = @(
    $Results | Where-Object Status -eq "Observed"
).Count

$NotObserved = @(
    $Results | Where-Object Status -eq "Not Observed"
).Count

$Errors = @(
    $Results | Where-Object Status -eq "Query Error"
).Count

Write-Host ""
Write-Host "VALIDATION SUMMARY" -ForegroundColor Cyan
Write-Host "Event types checked: $($Results.Count)"
Write-Host "Observed: $Observed" -ForegroundColor Green
Write-Host "Not observed: $NotObserved" -ForegroundColor Yellow
Write-Host "Query errors: $Errors"
Write-Host "Report saved to: $ReportPath" -ForegroundColor Cyan

