# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Operations/troubleshooting proof, shown with Graph automation.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-test-scenarios.png` — Controlled scenarios planned: success, failure, MFA required, Conditional Access grant/block, disabled leaver attempt.
## Before

- [ ] `evidence/redacted/02-before-scenario-times.png` — Scenario list with planned UK times for log correlation (in RESULTS.md).
## During change

- [ ] `evidence/redacted/03-during-signin-results.png` — Each sign-in result screen, no passwords/codes, timestamp noted per event.
## After

- [ ] `evidence/redacted/04-after-signin-log-filtered.png` — Sign-in log filtered to fictional user/time.
## Logs/verification

- [ ] `evidence/redacted/05-logs-detail-policy-auth.png` — Log detail: result, error code, policy applied, authentication/MFA requirement; audit cross-check.
- [ ] `evidence/redacted/06-showcase-timeline.png` — Investigation timeline: event → evidence → conclusion → next action.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — Log retention limits (Free vs P1/P2), scenarios not testable, lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
