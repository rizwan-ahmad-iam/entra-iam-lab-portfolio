# Premium controls — Designed, blocked by licence

**Status: Designed only. Not implemented.**

Conditional Access, Privileged Identity Management (PIM) and access reviews require Microsoft Entra ID P1/P2 licensing and were **not implemented** in the Entra ID Free lab used for the joiner, mover, leaver and sign-in work. No policy enforcement, eligible-role activation, review decision or removal outcome is claimed in this repository.

## Design intent

### Conditional Access — require MFA for a scoped test group
- Scope to one fictional test group and one test resource; never all users or all resources.
- Start in report-only mode and check the sign-in logs show which resource was evaluated.
- Exclude emergency-access accounts, confirm independent recovery, and define rollback before enforcement.
- Negative tests: an outside-group control account must not match the policy; an existing MFA claim must not be mistaken for a fresh prompt.

### PIM — eligible, time-boxed privileged access
- Assign eligibility, not permanent active access, for a fictional test account.
- Activate for the shortest offered duration with a recorded reason; complete MFA if challenged.
- Prove the active assignment, its end time, and expiry or deactivation in the audit log.
- Eligibility, activation and expiry are three separate states; each needs its own evidence.

### Access reviews — decisions applied and checked
- Review a fictional group with named approve and remove cases and recorded reasons.
- A reviewer decision is not a membership change until results are applied.
- Verify retained and removed members after apply, in both the review results and group membership.

## What would change the label
An authorised training tenant or a timed Entra ID P2 trial, run report-only first where applicable, with negative tests and audit/sign-in log proof for each control. Until then, these remain design summaries.
