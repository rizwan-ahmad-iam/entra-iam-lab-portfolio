# Steps — Lab 08: Microsoft Graph PowerShell — Automation Report

    ## Before you start
    - Windows laptop with PowerShell 7 (or Windows PowerShell 5.1) and internet access.
- Install once: `Install-Module Microsoft.Graph -Scope CurrentUser` (large download; or install only needed submodules: Microsoft.Graph.Users, Microsoft.Graph.Groups, Microsoft.Graph.Applications, Microsoft.Graph.Authentication).
- Sign in with your lab admin account. Consent only to the read scopes in the script. Never put passwords, tokens or client secrets in the script or repo.
- Output folder for CSVs is local/private. Only a redacted sample (test users only, domain/IDs removed) may go to GitHub.
    - Licence: Graph PowerShell works on Free tenants for users/groups. Audit-log cmdlets need suitable licence/permissions — the script must handle that gracefully.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Read `scripts/Get-IAMLabReport.ps1` fully before running it. Confirm: read-only cmdlets only, scopes listed, no secrets, output path is a parameter.
2. Connect privately as described below. Do not capture the sign-in or consent screen. Record only a sanitised post-run observation.
3. Run the report for LAB-* scope. Screenshot the console summary (counts only).
4. Open the three CSVs locally: users, groups, app assignments. Check counts against the portal (spot-check 2 users, 2 groups). Record the spot-check in RESULTS.md.
5. Create the REDACTED sample for GitHub: keep only lab test users, replace domain with <redacted>, remove object IDs/IPs. Save as `evidence/redacted/sample-report-redacted.csv` and screenshot it. The full CSVs stay out of Git — .gitignore already blocks them.
6. Error-handling check: run once with a wrong output path or disconnected session and confirm the script fails clearly without partial/false data. Note the behaviour in RESULTS.md. Screenshot optional.
7. Disconnect in finally as shown below, and record the outcome without capturing account details.
8. Explain the script in README/RESULTS: each section, each scope and why it is needed, how you would schedule it safely in real life (managed identity/automation account, not a personal password).
9. Close TICKET.md with report counts, spot-check result and evidence list.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Least privilege | Only read scopes requested; no write cmdlets | ☐ Pass ☐ Fail |
| Report produced | Users + groups + app-assignment CSVs created | ☐ Pass ☐ Fail |
| Spot-check passed | Portal counts match report for sampled items | ☐ Pass ☐ Fail |
| No raw data published | Only redacted sample in repo; full CSVs gitignored | ☐ Pass ☐ Fail |
| Session closed | Operator confirmed Disconnect-MgGraph ran | NOT RUN |

    ## Rollback / reset
    Nothing changed in the tenant (read-only). Delete local CSVs when finished; keep only the redacted sample.

    ## Risk this lab teaches
    Publishing raw directory exports leaks names, UPNs and IDs. Hard-coding credentials in scripts is a critical failure. Both are blocked by .gitignore + redaction rules in this repo.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Expected columns/counts are written in Before, so the After portal check is a real test, not a glance.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All','Application.Read.All') -NoWelcome
try {
    .\scripts\Get-IAMLabReport.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpns -GroupId $NamedGroupIds -ServicePrincipalId $LabAppIds -RunName $UniqueRunName
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
