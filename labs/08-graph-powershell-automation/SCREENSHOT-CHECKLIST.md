# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Automation proof, shown with Sign-in Investigation.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-script-design.png` — Script purpose, required Graph scopes, least-privilege reason, fictional test users/groups/apps, expected report columns.
## Before

- [ ] `evidence/redacted/02-before-manual-problem.png` — Manual problem the script solves + expected output (counts/columns) written before running.
## During change

- [ ] `evidence/redacted/03-during-powershell-run.png` — PowerShell run + output summary; tenant IDs, real emails, tokens and secrets hidden.
## After

- [ ] `evidence/redacted/04-after-sanitised-report.png` — Sanitised fictional CSV/report sample only (full CSV stays private).
- [ ] `evidence/redacted/05-after-error-handling-portal-check.png` — Error-handling behaviour + portal sample check proving report matches membership/assignments.
## Logs/verification

- [ ] `evidence/redacted/06-logs-script-readme-sample.png` — GitHub script + README (scopes/usage/safety) + sample fictional report committed; disconnect confirmed.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — Scope/licence limits, scheduling safely (managed identity, not personal password), lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md
