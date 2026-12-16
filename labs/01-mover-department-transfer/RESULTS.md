# Results — Lab 01: Mover — Department Transfer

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
| Old Sales group removed | Groups list has no LAB-Sales-Users | NOT RUN |
| Old CRM app access removed | No LAB-App-CRM-Users membership / no CRM assignment for user | NOT RUN |
| New Finance access present | LAB-Finance-Users + LAB-App-FinancePortal-Users present | NOT RUN |
| Attributes updated | Department = Finance, Job title = Finance Assistant | NOT RUN |
| Change is auditable | Audit log shows remove + add with actor and time | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-groups-apps.png` — Previous/new groups, previous/new apps, Assignment required = Yes on both apps, group-to-app assignments, fictional mover in previous group only.
- [ ] `evidence/redacted/02-before-membership.png` — Membership: previous group YES, new group NO.
- [ ] `evidence/redacted/03-before-previous-app-allowed.png` — Fresh sign-in (private window): previous app ALLOWED.
- [ ] `evidence/redacted/04-before-new-app-denied.png` — Fresh sign-in: new app DENIED.
- [ ] `evidence/redacted/05-during-removal-addition.png` — Removal from previous group + addition to new group, confirmation screens, timestamp noted in RESULTS.md.
- [ ] `evidence/redacted/06-after-membership.png` — Membership: previous NO, new YES; department/title updated.
- [ ] `evidence/redacted/07-after-previous-app-denied.png` — Fresh sign-in: previous app now DENIED.
- [ ] `evidence/redacted/08-after-new-app-allowed.png` — Fresh sign-in: new app now ALLOWED.
- [ ] `evidence/redacted/09-logs-audit-signin.png` — Audit log for group changes + sign-in results; script output in RESULTS.md.
- [ ] `evidence/redacted/10-showcase-before-after-diagram.png` — Before/after diagram (previous access removed, new access added). No IDs/domain.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
