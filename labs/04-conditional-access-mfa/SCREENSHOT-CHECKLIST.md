# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Conditional Access proof.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-policy-design.png` — Policy purpose, included test users/groups, excluded break-glass account/group (name redacted), target apps, Require MFA grant control.
## Before

- [ ] `evidence/redacted/02-before-behaviour-whatif.png` — Sign-in behaviour before policy + What If expected result.
## During change

- [ ] `evidence/redacted/03-during-assignments-targets.png` — Policy assignments, target resources, conditions.
- [ ] `evidence/redacted/04-during-grant-whatif-enable.png` — Grant controls, What If result, report-only check, enablement confirmation.
## After

- [ ] `evidence/redacted/05-after-mfa-prompt-success.png` — Fresh sign-in shows MFA prompt, successful sign-in after MFA (no codes).
- [ ] `evidence/redacted/06-after-breakglass-exclusion.png` — Break-glass exclusion verified by scope/What If — do NOT sign in as break-glass for evidence.
## Logs/verification

- [ ] `evidence/redacted/07-logs-policy-applied.png` — Sign-in log: policy applied, MFA satisfied; script output in RESULTS.md.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — P1 licence note, scope limits (test group only), lockout/rollback lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
