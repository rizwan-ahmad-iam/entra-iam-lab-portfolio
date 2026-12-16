# Scripts

## Test-EntraLifecycleCheckpoint.ps1

Read-only Microsoft Graph verification for the three lifecycle end states in this lab. It checks one fictional account's enabled state and direct group memberships against the expected checkpoint and reports `PASS` or `MISMATCH`. It makes no directory changes.

### Safety
- Run only against an isolated lab tenant with fictional accounts. Never point it at a production directory.
- All tenant-specific values are parameters. No tenant ID, domain, account or group ID is stored in this repository; supply your own lab values at run time and do not commit them.
- Delegated scopes requested: `User.Read.All` and `GroupMember.Read.All` only. Stop if sign-in asks for unexpected permissions or organisation-wide consent.
- The script refuses to run if a Graph session is already open, verifies the connected tenant and scopes, and disconnects in a `finally` block.
- An error or incomplete read throws and produces no result; it is never reported as a pass.

### Example (placeholders — replace with your own lab values)
```powershell
./Test-EntraLifecycleCheckpoint.ps1 `
  -TenantId '<lab-tenant-id>' `
  -LabDomain '<lab-domain>.onmicrosoft.com' `
  -SalesGroupId '<sales-group-object-id>' `
  -CrmGroupId '<crm-group-object-id>' `
  -FinanceGroupId '<finance-group-object-id>' `
  -FinanceAppGroupId '<finance-app-group-object-id>' `
  -Checkpoint MoverAfter
```

### Expected output
One object with the UTC time, checkpoint, fictional account alias, expected and observed enabled state, expected and observed direct groups, and `Result` of `PASS` or `MISMATCH`, followed by confirmation that the Graph context is empty after disconnect.

Checkpoints: `JoinerAfter` (enabled, two Finance groups), `MoverAfter` (enabled, two Finance groups), `LeaverAfter` (disabled, zero direct groups).
