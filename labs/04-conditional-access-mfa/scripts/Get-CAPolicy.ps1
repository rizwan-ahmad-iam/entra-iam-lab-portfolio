# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: Policy.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][guid]$PolicyId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('Policy.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$p = Get-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $PolicyId
if ($p.DisplayName -ne 'LAB-CA-Require-MFA-TestUsers') { throw 'Unexpected lab policy.' }
$p | Select-Object DisplayName,State,@{n='IncludesAllUsers';e={'All' -in $_.Conditions.Users.IncludeUsers}},@{n='IncludedGroupCount';e={@($_.Conditions.Users.IncludeGroups | Where-Object {$_}).Count}},@{n='GrantControls';e={$_.GrantControls.BuiltInControls -join ','}}
# Verify exact include/exclude targets and What If/sign-in results in the portal.
