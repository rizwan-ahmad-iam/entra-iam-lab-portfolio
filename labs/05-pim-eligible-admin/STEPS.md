# Steps — Lab 05: PIM — Eligible Admin Access

    ## Before you start
    - Test user: `lab.pim01` (standard user, no permanent admin roles).
- Role choice: a low-privilege role for the lab, e.g. Helpdesk Administrator. Do NOT use Global Administrator for practice evidence.
- Activation settings decided in advance: maximum duration 1 hour, justification required, MFA on activation if your tenant allows.
- A second admin account to make the eligible assignment (you cannot approve your own lab if approval is required — set approval off for the lab or use the second account).
    - Licence: PIM needs Microsoft Entra ID P2 (or trial). If unavailable, document the design and mark 'blocked on licence' — never present a permanent role assignment as PIM.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: Users > lab.pim01 > Assigned roles shows no admin role. Screenshot.
2. Create eligible assignment: Identity governance > Privileged Identity Management > Microsoft Entra roles > Roles > Helpdesk Administrator > Add assignments > lab.pim01, Assignment type = Eligible, duration e.g. 7 days eligibility. Screenshot.
3. Set activation rules if you control them: Role settings > activation max duration 1 hour, require justification, require MFA. Screenshot.
4. Screenshot lab.pim01's view: PIM > My roles shows Eligible, not Active.
5. Activate: sign in as lab.pim01 (private window) > PIM > My roles > Activate > reason/justification 'Lab ticket REQ-LAB-005 — verify just-in-time access', duration 30–60 minutes. Screenshot activation form (no codes) and success.
6. Verify active: My roles / Assigned roles now shows Active with an end time. Screenshot. Do one harmless admin check the role allows (e.g. view a test user's properties) and note it in RESULTS.md.
7. End access: either Deactivate now, or wait for expiry if duration was short. Screenshot showing back to Eligible/not active. State which happened — do not claim expiry if you deactivated manually.
8. Verify in logs: Audit logs filter PIM / role activation for lab.pim01 shows activation (and deactivation/expiry). Screenshot.
9. Run `scripts/Get-PIMAssignments.ps1` if your tenant/licence allows; paste output or record why it could not run.
10. Close TICKET.md: eligible period, activation window, justification, evidence.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | No permanent admin | Before: no active admin role | ☐ Pass ☐ Fail |
| Eligible assignment exists | Eligible, time-bound, low-privilege role | ☐ Pass ☐ Fail |
| Activation controlled | Justification (+ MFA if set), max 1 hour | ☐ Pass ☐ Fail |
| Active window proven | Active role shows end time | ☐ Pass ☐ Fail |
| Access ended | Deactivated/expired and back to eligible; audit log entries present | ☐ Pass ☐ Fail |

    ## Rollback / reset
    PIM > Assignments > remove the eligible assignment for lab.pim01. Deactivate first if currently active.

    ## Risk this lab teaches
    Permanent admin rights are standing risk. Eligible + activation + expiry is just-in-time access. Practising with Global Administrator teaches the wrong habit.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- If privileged-access-unavailable cannot be tested safely, record that in Limits instead of attempting it.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','RoleEligibilitySchedule.Read.Directory') -NoWelcome
try {
    .\scripts\Get-PIMAssignments.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
