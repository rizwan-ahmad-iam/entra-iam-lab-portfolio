# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Governance proof, shown with Access Review.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-role-design.png` — Role chosen, why it is least privilege, eligible duration, justification/approval/MFA settings.
## Before

- [ ] `evidence/redacted/02-before-eligible-not-active.png` — Eligible assignment present, active role ABSENT, privileged access unavailable if safely testable.
## During change

- [ ] `evidence/redacted/03-during-activation-request.png` — Activation request with fictional justification, approval if configured, start/end time.
## After

- [ ] `evidence/redacted/04-after-active-window.png` — Role active during the window, with end time visible.
- [ ] `evidence/redacted/05-after-inactive-expired.png` — Role inactive/expired after duration or deactivation — state which; never claim expiry if you deactivated.
## Logs/verification

- [ ] `evidence/redacted/06-logs-pim-audit.png` — PIM activation/audit record + expiry proof; script output or licence block recorded.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — P2 licence note, approval limits in a one-person lab, lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
