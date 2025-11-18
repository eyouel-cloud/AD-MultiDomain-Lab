<#
.SYNOPSIS
    Bulk-creates Active Directory users from a CSV file.

.DESCRIPTION
    CSV format example:

    FirstName,LastName,Department,OU
    Alice,Admin,IT,"OU=IT,OU=Departments,DC=corp,DC=lab"

    Run:
        .\Bulk-User-Creation.ps1 -CsvPath .\users.csv
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$CsvPath
)

Import-Module ActiveDirectory

if (-not (Test-Path $CsvPath)) {
    Write-Error "CSV file not found: $CsvPath"
    exit 1
}

$users = Import-Csv $CsvPath

foreach ($user in $users) {
    $sam = ($user.FirstName.Substring(0,1) + $user.LastName).ToLower()
    $upn = "$sam@corp.lab"

    Write-Host "Creating user: $($user.FirstName) $($user.LastName) ($sam)"

    try {
        New-ADUser `
            -Name "$($user.FirstName) $($user.LastName)" `
            -GivenName $user.FirstName `
            -Surname $user.LastName `
            -SamAccountName $sam `
            -UserPrincipalName $upn `
            -Path $user.OU `
            -Enabled $true `
            -ChangePasswordAtLogon $true `
            -AccountPassword (ConvertTo-SecureString "P@ssw0rd123!" -AsPlainText -Force)
    }
    catch {
        Write-Warning "Failed to create user $sam : $_"
    }
}
