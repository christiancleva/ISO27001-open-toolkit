#Requires -Modules ActiveDirectory
<#
.SYNOPSIS
    Read-only Active Directory security baseline audit script for ISO/IEC 27001:2022 & NIS2 (ACN).
.DESCRIPTION
    Extracts audit evidence aligned with TECH-BRIDGE-01, PROC-04 (Access Review), and OBJ-01:
      1. Privileged group memberships (Domain Admins, Enterprise Admins, Schema Admins, Administrators, Backup Operators) [A.8.2 / PR.AA-05]
      2. Enabled accounts inactive for more than N days (default: 90), excluding newly created accounts [A.5.18 / PR.AA-01]
      3. Enabled accounts with PasswordNeverExpires or PasswordNotRequired set [A.5.17 / A.8.5]
      4. Default Domain Password Policy summary [A.5.17 / TECH-BRIDGE-01]
      5. Fine-Grained Password Policies (PSOs) for privileged accounts (16+ chars) [A.5.17 / TECH-BRIDGE-01]
.PARAMETER InactiveDays
    Threshold in days to flag inactive enabled accounts (default: 90).
.PARAMETER ExportPath
    Optional directory path to save UTF-8 CSV evidence files. Store outputs strictly in a private folder (e.g., private/ or internal archive).
.EXAMPLE
    .\audit_ad_baseline.ps1
.EXAMPLE
    .\audit_ad_baseline.ps1 -InactiveDays 90 -ExportPath "C:\Audits\2026-Q4"
.NOTES
    License: MIT
    Mode: Strictly Read-Only (makes no changes to Active Directory)
#>

[CmdletBinding()]
param (
    [int]$InactiveDays = 90,
    [string]$ExportPath = ""
)

$ErrorActionPreference = "Stop"
$Timestamp = Get-Date -Format "yyyy-MM-dd_HHmm"
$CutoffDate = (Get-Date).AddDays(-$InactiveDays)

Write-Host "=== ISO 27001 / NIS2 Active Directory Read-Only Audit ===" -ForegroundColor Cyan
Write-Host "Timestamp: $Timestamp | Inactivity Threshold: $InactiveDays days`n"

# 1. Privileged Groups Membership (A.8.2 / PR.AA-05)
$PrivilegedGroups = @("Domain Admins", "Enterprise Admins", "Schema Admins", "Administrators", "Backup Operators")
$PrivMembers = foreach ($Group in $PrivilegedGroups) {
    try {
        Get-ADGroupMember -Identity $Group -Recursive | ForEach-Object {
            [PSCustomObject]@{
                GroupName      = $Group
                SamAccountName = $_.SamAccountName
                Name           = $_.Name
                ObjectClass    = $_.objectClass
            }
        }
    } catch {
        Write-Warning "Group '$Group' not found or inaccessible in this domain."
    }
}

Write-Host "[1/5] Privileged Group Memberships (A.8.2 / PR.AA-05): $($PrivMembers.Count) entries" -ForegroundColor Yellow
$PrivMembers | Format-Table -AutoSize

# 2. Enabled but Inactive Accounts > N days, ignoring newly created accounts (A.5.18 / PR.AA-01)
$InactiveUsers = Get-ADUser -Filter { Enabled -eq $true } -Properties LastLogonDate, PasswordLastSet, WhenCreated, Department |
    Where-Object {
        (($null -eq $_.LastLogonDate) -and ($_.WhenCreated -lt $CutoffDate)) -or
        (($null -ne $_.LastLogonDate) -and ($_.LastLogonDate -lt $CutoffDate))
    } |
    Select-Object SamAccountName, Name, Department, WhenCreated, LastLogonDate, PasswordLastSet

Write-Host "[2/5] Enabled Accounts Inactive > $InactiveDays Days (A.5.18 / PR.AA-01): $($InactiveUsers.Count) entries" -ForegroundColor Yellow
$InactiveUsers | Format-Table -AutoSize

# 3. Enabled Accounts with PasswordNeverExpires or PasswordNotRequired (A.5.17 / A.8.5)
$WeakPwdFlags = Get-ADUser -Filter { Enabled -eq $true -and (PasswordNeverExpires -eq $true -or PasswordNotRequired -eq $true) } `
    -Properties PasswordNeverExpires, PasswordNotRequired, PasswordLastSet, Description |
    Select-Object SamAccountName, Name, PasswordNeverExpires, PasswordNotRequired, PasswordLastSet, Description

Write-Host "[3/5] Enabled Accounts with PasswordNeverExpires / PasswordNotRequired (A.5.17): $($WeakPwdFlags.Count) entries" -ForegroundColor Yellow
$WeakPwdFlags | Format-Table -AutoSize

# 4. Default Domain Password Policy (A.5.17 / TECH-BRIDGE-01)
$PwdPolicy = Get-ADDefaultDomainPasswordPolicy | Select-Object `
    MinPasswordLength, PasswordHistoryCount, MaxPasswordAge, ComplexityEnabled, LockoutThreshold, LockoutDuration

Write-Host "[4/5] Default Domain Password Policy (TECH-BRIDGE-01):" -ForegroundColor Yellow
$PwdPolicy | Format-List

# 5. Fine-Grained Password Policies / PSOs (16+ chars for privileged accounts - TECH-BRIDGE-01)
$FineGrainedPolicies = @()
try {
    $FineGrainedPolicies = @(Get-ADFineGrainedPasswordPolicy -Filter * | Select-Object `
        Name, Precedence, MinPasswordLength, PasswordHistoryCount, MaxPasswordAge, LockoutThreshold, LockoutDuration, `
        @{ Name = "AppliesTo"; Expression = { ($_.AppliesTo -join "; ") } })
} catch {
    Write-Warning "Unable to query Fine-Grained Password Policies (PSOs): $($_.Exception.Message)"
}

Write-Host "[5/5] Fine-Grained Password Policies / PSOs (TECH-BRIDGE-01): $($FineGrainedPolicies.Count) policies" -ForegroundColor Yellow
if ($FineGrainedPolicies.Count -gt 0) {
    $FineGrainedPolicies | Format-Table -AutoSize
} else {
    Write-Host "  No Fine-Grained Password Policies (PSOs) configured." -ForegroundColor DarkYellow
}

# Optional CSV Export for Audit Evidence (PROC-04 / AUD-YYYY-XX)
if (-not [string]::IsNullOrWhiteSpace($ExportPath)) {
    if (-not (Test-Path -Path $ExportPath)) {
        New-Item -ItemType Directory -Path $ExportPath -Force | Out-Null
    }
    $PrivMembers         | Export-Csv -Path (Join-Path $ExportPath "ad-privileged-groups-$Timestamp.csv") -NoTypeInformation -Encoding UTF8
    $InactiveUsers       | Export-Csv -Path (Join-Path $ExportPath "ad-inactive-users-$Timestamp.csv") -NoTypeInformation -Encoding UTF8
    $WeakPwdFlags        | Export-Csv -Path (Join-Path $ExportPath "ad-weak-password-flags-$Timestamp.csv") -NoTypeInformation -Encoding UTF8
    $PwdPolicy           | Export-Csv -Path (Join-Path $ExportPath "ad-password-policy-$Timestamp.csv") -NoTypeInformation -Encoding UTF8
    $FineGrainedPolicies | Export-Csv -Path (Join-Path $ExportPath "ad-fine-grained-policies-$Timestamp.csv") -NoTypeInformation -Encoding UTF8

    Write-Host "Audit CSV evidence exported to: $ExportPath" -ForegroundColor Green
    Write-Host "Reminder: NEVER commit real AD exports to a public repository." -ForegroundColor DarkYellow
}
