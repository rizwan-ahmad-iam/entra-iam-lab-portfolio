# Steps — Lab 06: Access Review — Reviewer Decision to Removal

    ## Before you start
    - Group: `LAB-AccessReview-Test` with 3 test members: lab.joiner01 (keep), lab.mover01 (keep), lab.leaver01 or a spare test user `lab.review-remove01` (to be denied/removed). Use a spare test user so earlier labs stay intact.
- Reviewer: a named test reviewer account (or yourself as reviewer for the lab — state that honestly; in real life the reviewer is the group/app owner).
- Decide now: one-time review, duration 1 day (or shortest your tenant allows), auto-apply results = ON so denied access is removed automatically.
    - Licence: Access reviews need Microsoft Entra ID P2 / ID Governance (or trial). If unavailable, write the design and mark 'blocked on licence' honestly.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: Groups > LAB-AccessReview-Test > Members shows all 3 test users. Screenshot.
2. Create review: Identity governance > Access reviews > New access review. Scope = group LAB-AccessReview-Test, reviewers = chosen reviewer, duration shortest practical, Auto apply results to resource = Yes, If reviewers don't respond = take no action (lab) — record your choices in RESULTS.md. Screenshot setup.
3. Start the review and screenshot it In progress. Note start/end times; some tenants take time to provision the review.
4. Reviewer decision: sign in as reviewer (or open My Access) > Access reviews > approve lab.joiner01 + lab.mover01 with reason 'Still needs access — lab', deny lab.review-remove01 with reason 'No longer needs access — lab ticket GOV-LAB-006'. Screenshot decisions.
5. Wait for the review to complete / apply results. If your tenant allows stopping/applying early, use it and record that you did. Screenshot review status Completed/Applied.
6. THE key verification: Groups > LAB-AccessReview-Test > Members. lab.review-remove01 must be GONE; the two approved users remain. Screenshot. A deny decision without removal is a failed lab — investigate auto-apply before claiming success.
7. Verify in audit logs: removal of lab.review-remove01 from the group by the access review service. Screenshot.
8. Export/record results: review Results tab screenshot or export saved to RESULTS.md summary.
9. Run `scripts/Verify-AccessReviewGroup.ps1`; paste final membership into RESULTS.md.
10. Close TICKET.md: decisions, auto-apply result, verified removal, evidence.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Review scoped correctly | Only LAB-AccessReview-Test, named reviewer | ☐ Pass ☐ Fail |
| Decisions recorded | 2 approve + 1 deny, each with reason | ☐ Pass ☐ Fail |
| Auto-apply worked | Review applied results | ☐ Pass ☐ Fail |
| Removal actually happened | Denied user absent from group members | ☐ Pass ☐ Fail |
| Auditable | Audit log shows service removal | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Re-add lab.review-remove01 to the group to reset the lab, and note the reset date in RESULTS.md.

    ## Risk this lab teaches
    Reviews that only collect decisions but never remove access give false assurance. Verification of actual membership after apply is the whole point.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Decision alone is NOT proof: the lab passes only when actual membership removal and denied app access are captured.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-AccessReviewGroup.ps1 -TenantId $LabTenantId -GroupId $LabReviewGroupId -ExpectedApprovedUserId $ApprovedLabUserIds -ExpectedDeniedUserId $DeniedLabUserId
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.
