# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Joiner–Mover–Leaver case + GitHub.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-starter-design.png` — Fictional starter design: department/job title, correct groups, app access list, and access that must NOT be granted.
## Before

- [ ] `evidence/redacted/02-before-user-absent.png` — User absent, or present without department group/app access.
## During change

- [ ] `evidence/redacted/03-during-user-creation.png` — User creation, temporary password NOT visible, require-change on.
- [ ] `evidence/redacted/04-during-groups-licence-mfa.png` — Group additions, licence assignment if tested, MFA registration requirement.
## After

- [ ] `evidence/redacted/05-after-enabled-groups-only.png` — User enabled, correct groups only, no direct app assignments.
- [ ] `evidence/redacted/06-after-signin-mfa-app-allowed.png` — Fresh sign-in succeeds with MFA; department app ALLOWED.
- [ ] `evidence/redacted/07-after-unrelated-app-denied.png` — Unrelated app DENIED (least-privilege proof).
## Logs/verification

- [ ] `evidence/redacted/08-logs-audit-signin.png` — Audit/sign-in logs + least-privilege explanation in RESULTS.md; script output pasted.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — Licence limits, what day-one provisioning adds in real life, lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
