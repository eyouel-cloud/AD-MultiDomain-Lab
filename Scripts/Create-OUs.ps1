<#
.SYNOPSIS
    Creates a basic OU structure for the corp.lab domain.

.DESCRIPTION
    This script creates top-level OUs for Servers, Workstations, Departments,
    and Service Accounts, along with sub-OUs for a few example departments.
#>

Import-Module ActiveDirectory

$ouBase = "DC=corp,DC=lab"

$ous = @(
    "OU=Servers,$ouBase",
    "OU=Workstations,$ouBase",
    "OU=Departments,$ouBase",
    "OU=ServiceAccounts,$ouBase",
    "OU=IT,OU=Departments,$ouBase",
    "OU=Finance,OU=Departments,$ouBase",
    "OU=HR,OU=Departments,$ouBase"
)

foreach ($ou in $ous) {
    try {
        if (-not (Get-ADOrganizationalUnit -LDAPFilter "(distinguishedName=$ou)" -ErrorAction SilentlyContinue)) {
            Write-Host "Creating OU: $ou"
            New-ADOrganizationalUnit -Name ($ou.Split(",")[0].Split("=")[1]) -Path ($ou.Substring($ou.IndexOf(",") + 1)) -ProtectedFromAccidentalDeletion $true
        }
        else {
            Write-Host "OU already exists: $ou"
        }
    }
    catch {
        Write-Warning "Failed to create OU $ou : $_"
    }
}
