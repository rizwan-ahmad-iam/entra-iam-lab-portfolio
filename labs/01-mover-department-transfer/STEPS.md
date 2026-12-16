# Steps — Lab 01: Mover — Department Transfer

    ## Before you start
    - Test user: `lab.mover01` (display name: Lab Mover 01), Department = Sales, Job title = Sales Assistant.
- Security groups: `LAB-Sales-Users`, `LAB-Finance-Users`, `LAB-App-CRM-Users`, `LAB-App-FinancePortal-Users`.
- Before starting: `lab.mover01` is a member of `LAB-Sales-Users` and `LAB-App-CRM-Users` only.
- If you have test enterprise apps, assign `LAB-App-CRM-Users` to the CRM test app and `LAB-App-FinancePortal-Users` to the Finance test app. If not, group membership itself is the access evidence — say so honestly in RESULTS.md.
    - Licence: Microsoft Entra ID Free is enough for users/groups. App assignment needs an enterprise app you control; a group assigned to a test app is enough.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: Entra admin centre > Users > lab.mover01 > Groups. Screenshot the two Sales/CRM memberships. Also screenshot Profile showing Department = Sales.
2. Write the expected end state in RESULTS.md before changing anything: member of LAB-Finance-Users + LAB-App-FinancePortal-Users; NOT a member of LAB-Sales-Users or LAB-App-CRM-Users; Department = Finance.
3. Remove old access first: Users > lab.mover01 > Groups > select LAB-Sales-Users > Remove. Repeat for LAB-App-CRM-Users. Note the exact time (UK time) for the audit-log check.
4. Add new access: Groups > Add memberships > LAB-Finance-Users and LAB-App-FinancePortal-Users.
5. Update identity attributes: Users > lab.mover01 > Edit properties > Department = Finance, Job title = Finance Assistant. Save.
6. Wait 2–5 minutes for propagation. Refresh the Groups blade. Screenshot the final memberships and Profile.
7. Verify app access: Enterprise applications > [test app] > Users and groups. Confirm the Finance group is assigned to the Finance app and the Sales/CRM group no longer gives this user the CRM app. Screenshot. If you have no test apps, record 'group-level verification only' in RESULTS.md instead of claiming app testing.
8. Verify in logs: Monitoring & health > Audit logs. Filter Activity = Add member to group / Remove member from group, Target = lab.mover01. Screenshot the remove + add entries with timestamps.
9. Run `scripts/Verify-Mover.ps1` (read-only) and save its output to RESULTS.md. It must show the two Finance groups and must NOT show the two Sales/CRM groups.
10. Close the ticket in TICKET.md: what changed, verification result, evidence filenames, time completed.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Old Sales group removed | Groups list has no LAB-Sales-Users | ☐ Pass ☐ Fail |
| Old CRM app access removed | No LAB-App-CRM-Users membership / no CRM assignment for user | ☐ Pass ☐ Fail |
| New Finance access present | LAB-Finance-Users + LAB-App-FinancePortal-Users present | ☐ Pass ☐ Fail |
| Attributes updated | Department = Finance, Job title = Finance Assistant | ☐ Pass ☐ Fail |
| Change is auditable | Audit log shows remove + add with actor and time | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Remove the two Finance groups, re-add the two Sales/CRM groups, set Department back to Sales. Record the rollback in RESULTS.md if you use it.

    ## Risk this lab teaches
    Privilege creep: movers are where old access is most often forgotten. Removing old access before adding new access, then verifying absence (not just presence), is the control.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Set Assignment required = Yes on both test enterprise apps, otherwise app denied/allowed tests prove nothing.
- Use a fresh private-window sign-in for every allowed/denied test; cached sessions hide the real result.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-Mover.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -GroupId $NamedOldAndNewGroupIds
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
