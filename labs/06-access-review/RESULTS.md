# Results — Lab 06: Access Review — Reviewer Decision to Removal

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
| Review scoped correctly | Only LAB-AccessReview-Test, named reviewer | NOT RUN |
| Decisions recorded | 2 approve + 1 deny, each with reason | NOT RUN |
| Auto-apply worked | Review applied results | NOT RUN |
| Removal actually happened | Denied user absent from group members | NOT RUN |
| Auditable | Audit log shows service removal | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-review-design.png` — Group under review, business purpose, fictional reviewer, schedule, auto-apply setting.
- [ ] `evidence/redacted/02-before-members-access.png` — Membership including fictional user who should be denied; app access allowed if safely testable.
- [ ] `evidence/redacted/03-during-review-decisions.png` — Review started; reviewer approves correct user, denies incorrect user, both with justification; results applied.
- [ ] `evidence/redacted/04-after-actual-membership.png` — Actual membership checked: denied user ABSENT, approved user present.
- [ ] `evidence/redacted/05-after-denied-app-fails.png` — Denied user's fresh app access FAILS.
- [ ] `evidence/redacted/06-logs-review-audit.png` — Review result + audit log of removal; script output in RESULTS.md.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
