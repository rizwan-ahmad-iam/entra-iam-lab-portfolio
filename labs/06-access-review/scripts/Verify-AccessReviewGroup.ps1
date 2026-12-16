# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: GroupMember.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][guid]$GroupId,
 [Parameter(Mandatory)][guid[]]$ExpectedApprovedUserId,
 [Parameter(Mandatory)][guid]$ExpectedDeniedUserId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('GroupMember.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$g = Get-MgGroup -GroupId $GroupId -Property Id,DisplayName,Visibility
if ($g.DisplayName -ne 'LAB-AccessReview-Test' -or $g.Visibility -eq 'HiddenMembership') { throw 'Unexpected or hidden lab group.' }
$members = @(Get-MgGroupMember -GroupId $g.Id -All)
[pscustomobject]@{ Group=$g.DisplayName; ApprovedExpected=$ExpectedApprovedUserId.Count; ApprovedPresent=@($ExpectedApprovedUserId | Where-Object { $_.ToString() -in $members.Id }).Count; DeniedPresent=($ExpectedDeniedUserId.ToString() -in $members.Id) }
