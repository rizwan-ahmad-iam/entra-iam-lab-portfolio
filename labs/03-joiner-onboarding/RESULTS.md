# Results — Lab 03: Joiner — Onboarding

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
| Account created correctly | Name, department, title, usage location correct; enabled | NOT RUN |
| Access via groups only | Two LAB-Finance* groups; no direct app assignment | NOT RUN |
| MFA registered | Authentication methods shows a registered method | NOT RUN |
| First sign-in works | Successful sign-in, password changed, MFA satisfied in log | NOT RUN |
| Auditable | Creation + group adds in audit log | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-starter-design.png` — Fictional starter design: department/job title, correct groups, app access list, and access that must NOT be granted.
- [ ] `evidence/redacted/02-before-user-absent.png` — User absent, or present without department group/app access.
- [ ] `evidence/redacted/03-during-user-creation.png` — User creation, temporary password NOT visible, require-change on.
- [ ] `evidence/redacted/04-during-groups-licence-mfa.png` — Group additions, licence assignment if tested, MFA registration requirement.
- [ ] `evidence/redacted/05-after-enabled-groups-only.png` — User enabled, correct groups only, no direct app assignments.
- [ ] `evidence/redacted/06-after-signin-mfa-app-allowed.png` — Fresh sign-in succeeds with MFA; department app ALLOWED.
- [ ] `evidence/redacted/07-after-unrelated-app-denied.png` — Unrelated app DENIED (least-privilege proof).
- [ ] `evidence/redacted/08-logs-audit-signin.png` — Audit/sign-in logs + least-privilege explanation in RESULTS.md; script output pasted.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
