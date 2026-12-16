# Lab 02 — Leaver — Offboarding

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Offboard a test user safely: disable first, revoke sessions, remove group/app access, and prove sign-in is blocked — without deleting the account straight away.

**Skills shown:** User lifecycle (leaver), session revocation, access removal, sign-in verification

**Licence note:** Free covers basic account/group offboarding. App-based access checks depend on the configured lab apps; group-based enterprise app assignment requires P1/P2. Verify any session-revocation outcome separately.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Verify-Leaver.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Joiner–Mover–Leaver case.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.
