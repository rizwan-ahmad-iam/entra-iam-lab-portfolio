# Results — Lab 02: Leaver — Offboarding

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Account disabled | AccountEnabled = False | NOT RUN |
| Sessions revoked | Revoke sessions completed before group removal finished | NOT RUN |
| Group/app access removed | No LAB-* memberships remain | NOT RUN |
| Sign-in blocked | Private-window sign-in fails with account-disabled message | NOT RUN |
| Object retained | User still exists (not deleted) for audit/retention | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-leaver-assignments.png` — Fictional leaver enabled, with groups, app assignments and role assignments listed.
- [ ] `evidence/redacted/02-before-enabled-access.png` — Account enabled, assignments present, successful sign-in/app access.
- [ ] `evidence/redacted/03-during-disable-revoke.png` — Disable account + revoke sessions/tokens, confirmations, timestamp.
- [ ] `evidence/redacted/04-during-removals.png` — Remove groups, app assignments and roles.
- [ ] `evidence/redacted/05-after-disabled-empty.png` — Account disabled; groups/apps/roles empty or leaver absent.
- [ ] `evidence/redacted/06-after-signin-fails.png` — Fresh sign-in FAILS (account disabled/blocked message, no password visible).
- [ ] `evidence/redacted/07-logs-audit-failed-signin.png` — Audit log for disable/revoke/removals + failed sign-in log; script output in RESULTS.md.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
