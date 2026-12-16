# Sign-in investigation

**Status: Implemented (Microsoft Entra ID Free lab scope), native evidence.**

## Business scenario
Support work depends on telling failure types apart: a wrong password, a disabled account and a policy block need different responses.

## Approved outcome
A controlled wrong-password attempt logged with error 50126, followed by correct-password authentication and a successful sign-in, correlated by timestamp.

## Evidence
![Wrong-password error 50126](../../evidence/selected/09-signin-50126.png)
*16 December 2026: sign-in failed with error 50126, “Error validating credentials due to invalid username or password.” Request and correlation IDs masked.*

## Timeline (16 December 2026, UTC)
- 17:36:00 — wrong-password attempt failed, error 50126.
- 17:36:10 — password step logged correct in Authentication Details.
- 17:36:12 — successful sign-in logged.

Compare the leaver case: error 50057 means the account is disabled, which is an account-state problem, not a credential problem.

## Limit — what was not proved
This is credential diagnosis and recovery only. It is not MFA, Conditional Access or self-service password reset proof.

## Lesson
Read the error code and Authentication Details before resetting anything; the log usually says which layer failed.
