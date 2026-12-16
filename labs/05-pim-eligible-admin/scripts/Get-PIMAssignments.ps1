# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, RoleEligibilitySchedule.Read.Directory.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'RoleEligibilitySchedule.Read.Directory' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$u = Get-MgUser -UserId $UserPrincipalName -Property Id
if (-not $u.Id) { throw 'Expected fictional user not found.' }
$id = ([guid]$u.Id).ToString()
Get-MgRoleManagementDirectoryRoleEligibilityScheduleInstance -Filter "principalId eq '$id'" -All |
 Select-Object StartDateTime,EndDateTime,MemberType
# Eligibility only. Record role, active interval and expiry/deactivation separately using the portal.
