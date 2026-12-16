# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: AuditLog.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName,
 [Parameter(Mandatory)][DateTimeOffset]$Since
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('AuditLog.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
if ($Since -lt [DateTimeOffset]::UtcNow.AddDays(-2) -or $Since -gt [DateTimeOffset]::UtcNow) { throw 'Choose the UTC start of the recent lab run, within two days.' }
$upn = $UserPrincipalName.Replace("'","''")
$from = $Since.UtcDateTime.ToString('yyyy-MM-ddTHH:mm:ssZ')
Get-MgAuditLogSignIn -Filter "userPrincipalName eq '$upn' and createdDateTime ge $from" -Top 25 |
 Select-Object CreatedDateTime,@{n='ErrorCode';e={$_.Status.ErrorCode}},AppDisplayName,ConditionalAccessStatus
# Conditional Access details may be withheld without separate permissions; use the portal, not extra consent by default.
