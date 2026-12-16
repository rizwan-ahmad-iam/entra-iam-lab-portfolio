# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Governance proof, shown with PIM.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-review-design.png` — Group under review, business purpose, fictional reviewer, schedule, auto-apply setting.
## Before

- [ ] `evidence/redacted/02-before-members-access.png` — Membership including fictional user who should be denied; app access allowed if safely testable.
## During change

- [ ] `evidence/redacted/03-during-review-decisions.png` — Review started; reviewer approves correct user, denies incorrect user, both with justification; results applied.
## After

- [ ] `evidence/redacted/04-after-actual-membership.png` — Actual membership checked: denied user ABSENT, approved user present.
- [ ] `evidence/redacted/05-after-denied-app-fails.png` — Denied user's fresh app access FAILS.
## Logs/verification

- [ ] `evidence/redacted/06-logs-review-audit.png` — Review result + audit log of removal; script output in RESULTS.md.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — P2/governance licence note, reviewer-independence limit, lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
