# Results — Lab 04: Conditional Access — Require MFA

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
| Scoped safely | Only LAB-CA-Test-Users included; break-glass excluded | NOT RUN |
| Report-only validated | What If + report-only log checked before enabling | NOT RUN |
| MFA enforced | Test sign-in prompted for MFA when policy On | NOT RUN |
| Log proves it | Sign-in log Conditional Access result = Success | NOT RUN |
| Rollback known | Policy can be set Off; recorded in ticket | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-policy-design.png` — Policy purpose, included test users/groups, excluded break-glass account/group (name redacted), target apps, Require MFA grant control.
- [ ] `evidence/redacted/02-before-behaviour-whatif.png` — Sign-in behaviour before policy + What If expected result.
- [ ] `evidence/redacted/03-during-assignments-targets.png` — Policy assignments, target resources, conditions.
- [ ] `evidence/redacted/04-during-grant-whatif-enable.png` — Grant controls, What If result, report-only check, enablement confirmation.
- [ ] `evidence/redacted/05-after-mfa-prompt-success.png` — Fresh sign-in shows MFA prompt, successful sign-in after MFA (no codes).
- [ ] `evidence/redacted/06-after-breakglass-exclusion.png` — Break-glass exclusion verified by scope/What If — do NOT sign in as break-glass for evidence.
- [ ] `evidence/redacted/07-logs-policy-applied.png` — Sign-in log: policy applied, MFA satisfied; script output in RESULTS.md.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
