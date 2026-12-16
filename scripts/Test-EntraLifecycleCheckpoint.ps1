<#
.SYNOPSIS
    Read-only verification of one Entra ID lifecycle checkpoint.

.DESCRIPTION
    Connects to Microsoft Graph with delegated read-only scopes, checks one
    fictional lab account's enabled state and direct group memberships
    against the expected checkpoint, reports PASS or MISMATCH, and
    disconnects. Makes no directory changes.

    All tenant-specific values are parameters supplied at run time.
    Nothing tenant-specific is stored in this repository.

    Run only against an isolated lab tenant with fictional accounts.
    Stop if sign-in requests unexpected permissions or organisation-wide
    consent.

.EXAMPLE
    ./Test-EntraLifecycleCheckpoint.ps1 -TenantId '<lab-tenant-id>' `
        -LabDomain '<lab-domain>.onmicrosoft.com' `
        -SalesGroupId '<sales-group-object-id>' `
        -CrmGroupId '<crm-group-object-id>' `
        -FinanceGroupId '<finance-group-object-id>' `
        -FinanceAppGroupId '<finance-app-group-object-id>' `
        -Checkpoint MoverAfter
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][guid]$TenantId,
    [Parameter(Mandatory)]
    [ValidatePattern('^[a-z0-9][a-z0-9-]*\.onmicrosoft\.com$')]
    [string]$LabDomain,
    [Parameter(Mandatory)][guid]$SalesGroupId,
    [Parameter(Mandatory)][guid]$CrmGroupId,
    [Parameter(Mandatory)][guid]$FinanceGroupId,
    [Parameter(Mandatory)][guid]$FinanceAppGroupId,
    [Parameter(Mandatory)]
    [ValidateSet('JoinerAfter', 'MoverAfter', 'LeaverAfter')]
    [string]$Checkpoint
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3

$requiredScopes = @('User.Read.All', 'GroupMember.Read.All')
$allowedScopes = $requiredScopes + @('openid', 'profile', 'email', 'offline_access')

# Expected end state per checkpoint: fictional alias, enabled flag, groups.
$financeGroups = @('LAB-App-FinancePortal-Users', 'LAB-Finance-Users')
switch ($Checkpoint) {
    'JoinerAfter' { $alias = 'lab.joiner01'; $expectedEnabled = $true;  $expectedGroups = $financeGroups }
    'MoverAfter'  { $alias = 'lab.mover01';  $expectedEnabled = $true;  $expectedGroups = $financeGroups }
    'LeaverAfter' { $alias = 'lab.leaver01'; $expectedEnabled = $false; $expectedGroups = @() }
}

$groupIdByName = [ordered]@{
    'LAB-Sales-Users'              = $SalesGroupId
    'LAB-App-CRM-Users'            = $CrmGroupId
    'LAB-Finance-Users'            = $FinanceGroupId
    'LAB-App-FinancePortal-Users'  = $FinanceAppGroupId
}
$groupIds = @($groupIdByName.Values | ForEach-Object { $_.ToString() })
if ([guid]::Empty.ToString() -in $groupIds -or
    @($groupIds | Sort-Object -Unique).Count -ne 4) {
    throw 'Supply four distinct, non-empty lab group IDs.'
}

if (Get-MgContext) {
    throw 'A Graph session is already open. Start a fresh PowerShell process.'
}

$disconnected = $false
try {
    Connect-MgGraph -TenantId $TenantId -ContextScope Process `
        -Scopes $requiredScopes -NoWelcome -ErrorAction Stop

    $ctx = Get-MgContext
    if ($null -eq $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or
        $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
        throw 'Graph context does not match the supplied lab tenant or process-scoped delegated session.'
    }
    if (@($requiredScopes | Where-Object { $_ -notin $ctx.Scopes }).Count -or
        @($ctx.Scopes | Where-Object { $_ -notin $allowedScopes }).Count) {
        throw 'Refusing an unexpectedly broad or incomplete scope set.'
    }

    # Resolve each supplied group ID to its expected fictional lab group.
    $groupNameById = @{}
    foreach ($name in $groupIdByName.Keys) {
        $id = $groupIdByName[$name].ToString()
        $group = Get-MgGroup -GroupId $id `
            -Property id, displayName, securityEnabled -ErrorAction Stop
        if ($null -eq $group -or $group.Id -ne $id -or
            $group.DisplayName -cne $name -or $group.SecurityEnabled -ne $true) {
            throw 'A supplied group did not resolve to the expected assigned lab security group.'
        }
        $groupNameById.Add($id, $name)
    }

    $upn = '{0}@{1}' -f $alias, $LabDomain
    $user = Get-MgUser -UserId $upn `
        -Property id, userPrincipalName, accountEnabled -ErrorAction Stop
    if ($null -eq $user -or $user.UserPrincipalName -ine $upn -or
        $null -eq $user.AccountEnabled) {
        throw 'Graph returned an unexpected principal or incomplete account properties.'
    }

    $observedGroups = @()
    $memberships = @(Get-MgUserMemberOfAsGroup -UserId $user.Id `
        -Property id -All -ErrorAction Stop)
    foreach ($membership in $memberships) {
        if ($null -eq $membership -or -not $membership.Id) {
            throw 'Direct membership returned an incomplete object.'
        }
        if ($groupNameById.ContainsKey($membership.Id)) {
            $observedGroups += $groupNameById[$membership.Id]
        } else {
            throw 'Unapproved direct group membership found; no checkpoint result produced.'
        }
    }

    $sortedExpected = @($expectedGroups | Sort-Object)
    $sortedObserved = @($observedGroups | Sort-Object)
    $pass = ($user.AccountEnabled -eq $expectedEnabled) -and
            (($sortedExpected -join ',') -ceq ($sortedObserved -join ','))

    [pscustomobject]@{
        Utc                    = [DateTimeOffset]::UtcNow.ToString('o')
        Checkpoint             = $Checkpoint
        FictionalAlias         = $alias
        ExpectedEnabled        = $expectedEnabled
        ObservedEnabled        = $user.AccountEnabled
        ExpectedDirectGroups   = $sortedExpected -join ', '
        ObservedDirectGroups   = $sortedObserved -join ', '
        Result                 = if ($pass) { 'PASS' } else { 'MISMATCH' }
    }
}
finally {
    if (Get-MgContext) { Disconnect-MgGraph | Out-Null }
    $disconnected = $null -eq (Get-MgContext)
    Write-Host ('Graph context empty after run: ' + $disconnected)
}
