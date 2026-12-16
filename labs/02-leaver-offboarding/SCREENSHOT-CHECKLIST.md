# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Joiner–Mover–Leaver case.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-leaver-assignments.png` — Fictional leaver enabled, with groups, app assignments and role assignments listed.
## Before

- [ ] `evidence/redacted/02-before-enabled-access.png` — Account enabled, assignments present, successful sign-in/app access.
## During change

- [ ] `evidence/redacted/03-during-disable-revoke.png` — Disable account + revoke sessions/tokens, confirmations, timestamp.
- [ ] `evidence/redacted/04-during-removals.png` — Remove groups, app assignments and roles.
## After

- [ ] `evidence/redacted/05-after-disabled-empty.png` — Account disabled; groups/apps/roles empty or leaver absent.
- [ ] `evidence/redacted/06-after-signin-fails.png` — Fresh sign-in FAILS (account disabled/blocked message, no password visible).
## Logs/verification

- [ ] `evidence/redacted/07-logs-audit-failed-signin.png` — Audit log for disable/revoke/removals + failed sign-in log; script output in RESULTS.md.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — Retention/deletion policy note, what a real leaver process adds (mailbox, devices, licences), lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
