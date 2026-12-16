# Steps — Lab 04: Conditional Access — Require MFA

    ## Before you start
    - Test group: `LAB-CA-Test-Users` containing only lab test users (e.g. lab.joiner01). NEVER scope this lab policy to All users.
- Break-glass/emergency admin account exists and will be EXCLUDED from the policy. Write its name in your private notes only, redacted in evidence.
- One test user with MFA registered and, if possible, one without, to see both outcomes.
- Know your rollback before you start: set policy state to Off.
    - Licence: Conditional Access needs Microsoft Entra ID P1 (or a trial / Microsoft 365 Business Premium). If your tenant has no P1, do the design + report-only steps your tenant allows and mark the lab 'blocked on licence' honestly — do not fake the result.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Design first in RESULTS.md: who (LAB-CA-Test-Users), what (cloud apps — name the test app if you scope narrowly), grant (Require MFA), exclusions (break-glass), state plan (Report-only -> On).
2. Create policy: Protection > Conditional Access > Policies > New policy. Name: `LAB-CA-Require-MFA-TestUsers`. Assignments: Users = LAB-CA-Test-Users, Exclude = break-glass account. Target resources = the test cloud app (or All cloud apps ONLY because scope is the test group — state which you chose and why). Grant = Require multifactor authentication. Enable policy = Report-only. Screenshot each blade (`01-policy-assignments.png`, `02-policy-grant.png`, `03-report-only.png`).
3. What If: Conditional Access > What If > test user + app. Screenshot the result showing this policy would apply.
4. Report-only sign-in test: sign in as the test user in a private window. Then Sign-in logs > that sign-in > Conditional Access tab: policy result = Report-only: Would have applied / failure reason MFA. Screenshot.
5. Enable: set policy state = On. Screenshot. Note the time.
6. Enforced test A (MFA registered): private-window sign-in prompts for MFA and succeeds after MFA. Screenshot prompt (no codes) + success.
7. Enforced test B (if you have a user without MFA): sign-in is interrupted to register MFA or blocked per your settings. Screenshot and explain the outcome. If you cannot test B, say so in RESULTS.md.
8. Verify in sign-in logs: Conditional Access tab shows Success for the enforced sign-in. Screenshot.
9. Run `scripts/Get-CAPolicy.ps1` (read-only) and paste the policy summary into RESULTS.md.
10. Close TICKET.md including rollback instruction and the date you will turn the lab policy Off or keep it scoped to test users.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Scoped safely | Only LAB-CA-Test-Users included; break-glass excluded | ☐ Pass ☐ Fail |
| Report-only validated | What If + report-only log checked before enabling | ☐ Pass ☐ Fail |
| MFA enforced | Test sign-in prompted for MFA when policy On | ☐ Pass ☐ Fail |
| Log proves it | Sign-in log Conditional Access result = Success | ☐ Pass ☐ Fail |
| Rollback known | Policy can be set Off; recorded in ticket | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Conditional Access > LAB-CA-Require-MFA-TestUsers > Enable policy = Off. Use the excluded break-glass account if you ever lock out test users.

    ## Risk this lab teaches
    Applying MFA policy to All users without exclusions can lock out admins. Report-only + test-group scoping + break-glass exclusion is the safe rollout pattern.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Verify break-glass exclusion by policy scope and What If only; never capture break-glass credentials or use it for a demo sign-in.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('Policy.Read.All') -NoWelcome
try {
    .\scripts\Get-CAPolicy.ps1 -TenantId $LabTenantId -PolicyId $LabPolicyId
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
