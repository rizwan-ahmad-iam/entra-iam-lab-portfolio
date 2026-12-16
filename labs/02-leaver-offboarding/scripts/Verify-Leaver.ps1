# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, GroupMember.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName,
 [Parameter(Mandatory)][guid[]]$GroupId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'GroupMember.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$u = Get-MgUser -UserId $UserPrincipalName -Property Id,DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
if (-not $u.Id) { throw 'Expected fictional user not found.' }
$u | Select-Object DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
foreach ($group in $GroupId) {
 $g = Get-MgGroup -GroupId $group -Property Id,DisplayName,Visibility
 if (-not $g.Id -or $g.DisplayName -notlike 'LAB-*' -or $g.Visibility -eq 'HiddenMembership') { throw 'Refusing missing, non-lab or hidden-membership group.' }
 $members = @(Get-MgGroupMember -GroupId $g.Id -All)
 [pscustomobject]@{ Group=$g.DisplayName; DirectMember=($u.Id -in $members.Id) }
}
# Scope is the named groups only. Check sessions, role/app assignments and blocked sign-in separately.
