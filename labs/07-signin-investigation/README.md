# Lab 07 — Sign-in Investigation — Entra Logs

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Investigate successful and failed sign-ins in Entra sign-in and audit logs and write a clear, evidence-based conclusion.

**Skills shown:** Sign-in log analysis, error codes, Conditional Access result reading, incident timeline

**Licence note:** Basic sign-in logs can be available in the portal on Free. Graph sign-in reporting and actual Conditional Access scenarios have separate P1-or-higher requirements.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Get-RecentSignIns.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Operations/troubleshooting proof, shown with Graph automation.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.
