# Steps — Lab 07: Sign-in Investigation — Entra Logs

    ## Before you start
    - Test user: `lab.signin01` (or reuse lab.joiner01) with MFA registered.
- Private/incognito window so cached sessions do not hide prompts.
- Plan exactly 3 events: (A) successful sign-in with MFA, (B) failed sign-in with a wrong password ONCE (do not trigger lockout), (C) successful sign-in again. Note UK times for each.
- Never screenshot a typed password. The failure screenshot is the error page/log, not the password field filled.
    - Licence: Sign-in logs: Free tenant keeps limited retention; P1/P2 keep longer. Work the same day you generate the events.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Generate events A, B, C as planned. Write exact times in RESULTS.md immediately.
2. Open Monitoring & health > Sign-in logs. Filter User = lab.signin01, date = today. Screenshot the list showing success + failure, redacting IP address and location detail.
3. Open the FAILED sign-in. Record: Status, Sign-in error code (e.g. 50126 = invalid username/password), Failure reason, application, Conditional Access result. Screenshot Basic info + Status.
4. Open the SUCCESSFUL sign-in after it. Record authentication requirement, MFA result, Conditional Access policies applied and result. Screenshot and the Conditional Access tab.
5. Check Audit logs for the same window: any password change, MFA method change, account disable/enable, or policy change that could explain the report? Screenshot relevant entries or record 'no related audit events'.
6. Build the timeline table in RESULTS.md: time | event | result | error code | CA/MFA | interpretation.
7. Write the conclusion in plain English: most likely cause (e.g. mistyped password, then correct password + MFA), what you ruled out (account disabled? CA block? MFA failure?), and what you would do if failures continued (check lockout/smart lockout, password reset process, risk detections if licensed).
8. Optional Graph check: run `scripts/Get-RecentSignIns.ps1` (needs AuditLog.Read.All + suitable licence) and compare with portal. Record honestly if licence/permissions blocked it.
9. Close TICKET.md with conclusion and evidence list.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Failure found | Failed sign-in located with error code + reason | ☐ Pass ☐ Fail |
| Success confirmed | Later success with MFA + CA result Success | ☐ Pass ☐ Fail |
| Audit cross-check done | Related changes checked, present or absent recorded | ☐ Pass ☐ Fail |
| Timeline written | Times/events in order in RESULTS.md | ☐ Pass ☐ Fail |
| Conclusion evidence-based | Cause + ruled-out items + next steps stated | ☐ Pass ☐ Fail |

    ## Rollback / reset
    No tenant change to roll back. If you triggered smart lockout, wait for it to clear and record it — that itself is a finding.

    ## Risk this lab teaches
    Guessing instead of reading the error code. Also: IP addresses, device IDs and correlation IDs in screenshots must be redacted before GitHub/LinkedIn.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Generate each scenario once, in order, noting the exact time — one wrong-password failure only, never trigger lockout for evidence.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('AuditLog.Read.All') -NoWelcome
try {
    .\scripts\Get-RecentSignIns.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -Since $LabStartUtc
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
