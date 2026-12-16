# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, GroupMember.Read.All, Application.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][string[]]$UserPrincipalName,
 [Parameter(Mandatory)][guid[]]$GroupId,
 [Parameter(Mandatory)][guid[]]$ServicePrincipalId,
 [Parameter(Mandatory)][ValidatePattern('^[A-Za-z0-9][A-Za-z0-9-]{0,35}$')][string]$RunName
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'GroupMember.Read.All', 'Application.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }

if (@($UserPrincipalName | Where-Object { $_ -notmatch '^lab[.-][^@]+@[^@]+$' }).Count) { throw 'Only fictional lab UPNs are permitted.' }
$users = @(foreach ($upn in $UserPrincipalName) {
 $u = Get-MgUser -UserId $upn -Property Id,DisplayName,Department,JobTitle,AccountEnabled
 if (-not $u.Id) { throw 'A requested fictional user could not be resolved.' }
 $u | Select-Object DisplayName,Department,JobTitle,AccountEnabled
})
$groupsById = @{}
$groups = @(foreach ($id in $GroupId) {
 $g = Get-MgGroup -GroupId $id -Property Id,DisplayName,Visibility
 if (-not $g.Id -or $g.DisplayName -notlike 'LAB-*' -or $g.Visibility -eq 'HiddenMembership') { throw 'Refusing missing, non-lab or hidden-membership group.' }
 $groupsById[$g.Id] = $g.DisplayName
 [pscustomobject]@{Group=$g.DisplayName;DirectMemberCount=@(Get-MgGroupMember -GroupId $g.Id -All).Count}
})
$apps = @(foreach ($id in $ServicePrincipalId) {
 $app = Get-MgServicePrincipal -ServicePrincipalId $id -Property Id,DisplayName
 if (-not $app.Id -or $app.DisplayName -notlike 'LAB-*') { throw 'Refusing missing or non-lab enterprise app.' }
 foreach ($assignment in @(Get-MgServicePrincipalAppRoleAssignedTo -ServicePrincipalId $app.Id -All)) {
  if ($assignment.PrincipalType -eq 'Group' -and $assignment.PrincipalId -and $groupsById.ContainsKey($assignment.PrincipalId.ToString())) {
   [pscustomobject]@{App=$app.DisplayName;AssignedGroup=$groupsById[$assignment.PrincipalId.ToString()]}
  }
 }
})
# No directory-wide enumeration; any failed read stops the report before export.
$private = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Zee-IAM-Work/Evidence-Private'
if (-not (Test-Path -LiteralPath $private -PathType Container) -or ((Get-Item -LiteralPath $private).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Create and verify the local private evidence folder first.' }
$out = Join-Path $private ("Graph-" + $RunName)
if (Test-Path -LiteralPath $out) { throw 'Choose a new run name; existing evidence will not be overwritten.' }
[void](New-Item -ItemType Directory -Path $out)
$users | Export-Csv -LiteralPath (Join-Path $out 'users.csv') -NoTypeInformation
$groups | Export-Csv -LiteralPath (Join-Path $out 'groups.csv') -NoTypeInformation
$appFile = Join-Path $out 'app-assignments.csv'
if ($apps.Count) { $apps | Export-Csv -LiteralPath $appFile -NoTypeInformation }
else { '"App","AssignedGroup"' | Set-Content -LiteralPath $appFile }
[pscustomobject]@{Users=$users.Count;Groups=$groups.Count;RequestedApps=$ServicePrincipalId.Count;MatchingAssignments=$apps.Count}
# This report is not evidence of effective sign-in access. Run Disconnect-MgGraph in a finally block.
