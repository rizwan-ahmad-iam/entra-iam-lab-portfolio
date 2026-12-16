# Steps — Lab 03: Joiner — Onboarding

    ## Before you start
    - New test user to create: `lab.joiner01`, Department = Finance, Job title = Finance Assistant, Usage location = United Kingdom.
- Groups ready: `LAB-Finance-Users`, `LAB-App-FinancePortal-Users`.
- A private/incognito window and an authenticator app (or other MFA method your tenant allows) for the first sign-in test.
- Decide the temporary password handling now: it is never screenshotted, never committed, and 'require change at next sign-in' stays on.
    - Licence: Entra ID Free for user/groups/MFA. A licence (e.g. Microsoft 365) is optional; record honestly if none was available.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Create the user: Users > New user > Create new user. Display name, username lab.joiner01, Department/Job title/Usage location as above, Account enabled = Yes, temporary password with 'require change' on. Screenshot the filled form BEFORE saving, password hidden.
2. Screenshot the created profile. Record the UPN in RESULTS.md with the domain redacted for GitHub (lab.joiner01@<redacted>).
3. Add group access only: Groups > Add memberships > LAB-Finance-Users + LAB-App-FinancePortal-Users. Screenshot.
4. Check app assignment path: Enterprise applications > [Finance test app] > Users and groups shows the group, not the individual user. Screenshot or record group-level-only honestly.
5. Licence step: assign a licence only if your lab tenant has a spare one; screenshot Licenses blade or write 'no licence available in lab tenant — access verified at group/app level'.
6. First sign-in test: private window > sign in as lab.joiner01 > change password > register MFA when prompted. Screenshot MFA registration success and the landing page, no codes/passwords visible.
7. Verify authentication methods: Users > lab.joiner01 > Authentication methods shows the registered method. Screenshot with method details redacted.
8. Verify in logs: Audit logs show user creation + group adds; Sign-in logs show the successful first sign-in with MFA satisfied. Screenshot.
9. Run `scripts/Verify-Joiner.ps1`; paste output into RESULTS.md.
10. Close TICKET.md: account ready, access given, MFA status, evidence list.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Account created correctly | Name, department, title, usage location correct; enabled | ☐ Pass ☐ Fail |
| Access via groups only | Two LAB-Finance* groups; no direct app assignment | ☐ Pass ☐ Fail |
| MFA registered | Authentication methods shows a registered method | ☐ Pass ☐ Fail |
| First sign-in works | Successful sign-in, password changed, MFA satisfied in log | ☐ Pass ☐ Fail |
| Auditable | Creation + group adds in audit log | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Disable lab.joiner01 and remove groups to reset the lab. Delete only after you have exported/kept the evidence you need.

    ## Risk this lab teaches
    Direct per-user app assignments do not scale and are forgotten at mover/leaver time. Group-based access is the control. Temporary passwords must never appear in evidence.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Write the must-not-grant list in Creating, then prove it with the unrelated-app-denied test in After.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-Joiner.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -GroupId $ApprovedAndExcludedGroupIds
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
