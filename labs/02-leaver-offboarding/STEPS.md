# Steps — Lab 02: Leaver — Offboarding

    ## Before you start
    - Test user: `lab.leaver01`, enabled, member of `LAB-Sales-Users` and `LAB-App-CRM-Users`.
- You know the test user's password and can sign in as them in a private/incognito window before the lab (proves the 'before' state).
- Never use a real person's account for this lab.
    - Licence: Entra ID Free is enough. Licence removal needs a licence assigned to the test user (optional).
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: screenshot profile (Account enabled = Yes) and groups. Sign in as lab.leaver01 in a private window and screenshot the successful landing page, no password visible.
2. Disable first: Users > lab.leaver01 > Edit properties > Account enabled = No (or Block sign-in). Save. Note the time. Screenshot.
3. Revoke sessions: Users > lab.leaver01 > Revoke sessions. This invalidates refresh tokens so existing sessions cannot silently continue. Screenshot the confirmation.
4. Remove access: Groups blade > remove every LAB-* group. Then Enterprise applications assignments if any were direct (not via group). Screenshot empty/remaining memberships.
5. Remove licences if assigned: Users > lab.leaver01 > Licenses > remove. Record 'no licence assigned' honestly if none.
6. Do NOT delete the user. Write in RESULTS.md why: retention, audit, mailbox/data handover and accidental-deletion recovery come before deletion, per company policy.
7. Verify blocked sign-in: private window, try to sign in as lab.leaver01. Screenshot the blocked/disabled message, password field empty/hidden.
8. Verify in logs: Sign-in logs filtered to lab.leaver01 show the failed/blocked attempt; Audit logs show disable + group removals. Screenshot.
9. Run `scripts/Verify-Leaver.ps1` and paste output into RESULTS.md: AccountEnabled = False and no LAB-* groups.
10. Close TICKET.md with times, evidence list and retention note.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Account disabled | AccountEnabled = False | ☐ Pass ☐ Fail |
| Sessions revoked | Revoke sessions completed before group removal finished | ☐ Pass ☐ Fail |
| Group/app access removed | No LAB-* memberships remain | ☐ Pass ☐ Fail |
| Sign-in blocked | Private-window sign-in fails with account-disabled message | ☐ Pass ☐ Fail |
| Object retained | User still exists (not deleted) for audit/retention | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Re-enable the account and re-add groups only if this was a lab reset. In real life a leaver rollback needs manager/HR approval — write that in RESULTS.md.

    ## Risk this lab teaches
    Disabling without revoking sessions can leave existing tokens working until expiry. Deleting immediately can break retention, eDiscovery and recovery.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- List role assignments in Creating and remove them in During — a leaver with a leftover role is a failed lab.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-Leaver.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -GroupId $AllInScopeLabGroupIds
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
