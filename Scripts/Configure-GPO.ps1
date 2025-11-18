<#
.SYNOPSIS
    Example script to create and link a security baseline GPO.

.NOTES
    Requires Group Policy cmdlets (RSAT / GPMC).
#>

Import-Module GroupPolicy

$gpoName = "Corp-Security-Baseline"
$scopeOU = "OU=Workstations,DC=corp,DC=lab"

$gpo = Get-GPO -Name $gpoName -ErrorAction SilentlyContinue
if (-not $gpo) {
    Write-Host "Creating GPO: $gpoName"
    $gpo = New-GPO -Name $gpoName
} else {
    Write-Host "GPO already exists: $gpoName"
}

Write-Host "Linking GPO to $scopeOU"
New-GPLink -Name $gpo.DisplayName -Target $scopeOU -Enforced $false

Write-Host "Edit '$gpoName' in GPMC to configure password, lockout, firewall, and other baseline settings."
