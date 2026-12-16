# Leaver offboarding

**Status: Implemented (Microsoft Entra ID Free lab scope), native evidence.**

## Business scenario
A leaver must lose account access and group memberships promptly, and the block must be provable, not assumed.

## Approved outcome
Baseline enabled account with two groups and a successful sign-in, then: account disabled, sessions revoked, group memberships removed to zero, and a fresh sign-in denied.

## Evidence
![Leaver after: zero groups](../../evidence/selected/07-leaver-zero-groups.png)
*After: “Not a member of any groups.”*

![Leaver fresh sign-in denied, error 50057](../../evidence/selected/08-leaver-signin-50057.png)
*Negative test, 16 December 2026: fresh sign-in failed with error 50057, “The user account is disabled.” Request and correlation IDs masked.*

## Verification
Disable, session revocation and both group removals were recorded in the audit log during the lab; the fresh sign-in failure above is the end-to-end negative test. A read-only Microsoft Graph after-state check (disabled, zero direct groups) is documented in the [main README](../../README.md) as a text record.

## Limit — what was not proved
Instant expiry of every existing token in every application, and downstream app account teardown, were not proved. Blocking the next sign-in is not blanket token expiry.

## Lesson
Disable, revoke, remove — then run the negative test. A revocation record alone does not show the account can no longer sign in.
