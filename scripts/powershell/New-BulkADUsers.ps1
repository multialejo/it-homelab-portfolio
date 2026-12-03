<#
.SYNOPSIS
    Creates Active Directory users in bulk from a CSV file (Project 05).

.DESCRIPTION
    For each row (FirstName, LastName, Department, Title) the script:
      - builds a username like "atorres" (first initial + last name, lower case)
      - skips the row if the user already exists
      - creates the user in OU=<Department>,OU=LAB Users,<domain DN>
      - adds them to a security group named "GG-<Department>" (if it exists)
      - sets a temporary password that must be changed at first logon
    Every result is written to a log file so the run can be audited.

.EXAMPLE
    .\New-BulkADUsers.ps1 -CsvPath .\users.csv -WhatIf
    .\New-BulkADUsers.ps1 -CsvPath .\users.csv

.NOTES
    Run on DC01 (or a machine with RSAT) as a domain admin. Lab use only.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ Test-Path $_ -PathType Leaf })]
    [string]$CsvPath,

    [string]$ParentOU = 'OU=LAB Users',

    [string]$LogPath = ".\New-BulkADUsers_$(Get-Date -Format 'yyyyMMdd_HHmmss').log"
)

Import-Module ActiveDirectory -ErrorAction Stop

$domain     = Get-ADDomain
$domainDN   = $domain.DistinguishedName
$upnSuffix  = $domain.DNSRoot
$tempPass   = Read-Host -AsSecureString 'Temporary password for new users'
$stopwatch  = [System.Diagnostics.Stopwatch]::StartNew()
$results    = @()

function Write-Log {
    param([string]$Message, [string]$Level = 'INFO')
    $line = '{0} [{1}] {2}' -f (Get-Date -Format 's'), $Level, $Message
    Add-Content -Path $LogPath -Value $line
    Write-Host $line
}

foreach ($row in Import-Csv -Path $CsvPath) {
    $first = $row.FirstName.Trim()
    $last  = $row.LastName.Trim()
    $sam   = ($first.Substring(0,1) + $last).ToLower() -replace '[^a-z0-9]', ''
    $ou    = "OU=$($row.Department),$ParentOU,$domainDN"

    if (Get-ADUser -Filter "SamAccountName -eq '$sam'" -ErrorAction SilentlyContinue) {
        Write-Log "SKIP  $sam already exists" 'WARN'
        $results += [pscustomobject]@{ User = $sam; Result = 'Skipped (exists)' }
        continue
    }

    $params = @{
        Name                  = "$first $last"
        GivenName             = $first
        Surname               = $last
        DisplayName           = "$first $last"
        SamAccountName        = $sam
        UserPrincipalName     = "$sam@$upnSuffix"
        Department            = $row.Department
        Title                 = $row.Title
        Path                  = $ou
        AccountPassword       = $tempPass
        ChangePasswordAtLogon = $true
        Enabled               = $true
    }

    if ($PSCmdlet.ShouldProcess($sam, "Create AD user in $ou")) {
        try {
            New-ADUser @params -ErrorAction Stop
            $group = "GG-$($row.Department)"
            if (Get-ADGroup -Filter "Name -eq '$group'" -ErrorAction SilentlyContinue) {
                Add-ADGroupMember -Identity $group -Members $sam
            }
            Write-Log "OK    $sam created in $ou"
            $results += [pscustomobject]@{ User = $sam; Result = 'Created' }
        }
        catch {
            Write-Log "FAIL  $sam : $($_.Exception.Message)" 'ERROR'
            $results += [pscustomobject]@{ User = $sam; Result = "Failed: $($_.Exception.Message)" }
        }
    }
}

$stopwatch.Stop()
$results | Format-Table -AutoSize
Write-Log ("Done: {0} rows in {1:N1} s. Log: {2}" -f $results.Count, $stopwatch.Elapsed.TotalSeconds, $LogPath)
