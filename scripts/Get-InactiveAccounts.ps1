<#
.SYNOPSIS
Lists user accounts inactive for a number of days and exports them to CSV.

.DESCRIPTION
Read-only audit: it does not modify, disable or move any account.
Built-in accounts such as Guest and krbtgt may appear in the output and should be reviewed, not removed.

.EXAMPLE
.\Get-InactiveAccounts.ps1 -DaysInactive 90 -OutputPath C:\inativos_ad.csv
#>
param(
[int]$DaysInactive = 90,
[string]$OutputPath = ".\inativos_ad.csv"
)

Import-Module ActiveDirectory

Search-ADAccount -AccountInactive -TimeSpan ([TimeSpan]::FromDays($DaysInactive)) -UsersOnly |
Select-Object Name, SamAccountName, Enabled, LastLogonDate, DistinguishedName |
Sort-Object LastLogonDate |
Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8

Write-Host "Report saved to $OutputPath"
