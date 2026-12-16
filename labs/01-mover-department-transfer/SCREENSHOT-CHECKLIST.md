# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Flagship LinkedIn Featured proof; also part of the Joiner–Mover–Leaver case.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-groups-apps.png` — Previous/new groups, previous/new apps, Assignment required = Yes on both apps, group-to-app assignments, fictional mover in previous group only.
## Before

- [ ] `evidence/redacted/02-before-membership.png` — Membership: previous group YES, new group NO.
- [ ] `evidence/redacted/03-before-previous-app-allowed.png` — Fresh sign-in (private window): previous app ALLOWED.
- [ ] `evidence/redacted/04-before-new-app-denied.png` — Fresh sign-in: new app DENIED.
## During change

- [ ] `evidence/redacted/05-during-removal-addition.png` — Removal from previous group + addition to new group, confirmation screens, timestamp noted in RESULTS.md.
## After

- [ ] `evidence/redacted/06-after-membership.png` — Membership: previous NO, new YES; department/title updated.
- [ ] `evidence/redacted/07-after-previous-app-denied.png` — Fresh sign-in: previous app now DENIED.
- [ ] `evidence/redacted/08-after-new-app-allowed.png` — Fresh sign-in: new app now ALLOWED.
## Logs/verification

- [ ] `evidence/redacted/09-logs-audit-signin.png` — Audit log for group changes + sign-in results; script output in RESULTS.md.
- [ ] `evidence/redacted/10-showcase-before-after-diagram.png` — Before/after diagram (previous access removed, new access added). No IDs/domain.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — What was not tested (e.g. no real apps = group-level only), licence limits, lesson learned.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
