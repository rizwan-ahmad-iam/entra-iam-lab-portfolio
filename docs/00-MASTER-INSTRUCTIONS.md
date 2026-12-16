# Master instructions — Entra ID IAM Lab Portfolio (8 labs)

This is the full instruction set. The same 8 labs live in this GitHub repo
and are shown on LinkedIn as proof **only after each lab reaches
"Repeat verified"**. Nothing is claimed before it is done.

## 1. Where this lives on your laptop
```text
Documents\Zee-IAM-Work\GitHub\entra-iam-lab-portfolio   <- this repo (public)
Documents\Zee-IAM-Work\Evidence-Private\               <- unredacted originals (NEVER committed)
```
Create both folders. Extract/clone this repo into the first path exactly.

## 2. The 8 labs
- Lab 01 [Mover — Department Transfer](../labs/01-mover-department-transfer/STEPS.md) — Move a test user from Sales to Finance: remove every old-department access, add only the new-department access, then prove both sides.
- Lab 02 [Leaver — Offboarding](../labs/02-leaver-offboarding/STEPS.md) — Offboard a test user safely: disable first, revoke sessions, remove group/app access, and prove sign-in is blocked — without deleting the account straight away.
- Lab 03 [Joiner — Onboarding](../labs/03-joiner-onboarding/STEPS.md) — Onboard a new starter end to end: account, attributes, group-based app access, MFA registration and a verified first sign-in.
- Lab 04 [Conditional Access — Require MFA](../labs/04-conditional-access-mfa/STEPS.md) — Require MFA for a test group with a Conditional Access policy, safely: report-only first, What If check, then enable for test users only.
- Lab 05 [PIM — Eligible Admin Access](../labs/05-pim-eligible-admin/STEPS.md) — Give a test user eligible (not permanent) admin access with Privileged Identity Management, activate it with justification, and prove it expires.
- Lab 06 [Access Review — Reviewer Decision to Removal](../labs/06-access-review/STEPS.md) — Run an access review on a test group, have the reviewer deny one member, and prove the access was actually removed — not just decided.
- Lab 07 [Sign-in Investigation — Entra Logs](../labs/07-signin-investigation/STEPS.md) — Investigate successful and failed sign-ins in Entra sign-in and audit logs and write a clear, evidence-based conclusion.
- Lab 08 [Microsoft Graph PowerShell — Automation Report](../labs/08-graph-powershell-automation/STEPS.md) — Automate a users/groups/app-access report with Microsoft Graph PowerShell, using least-privilege read scopes, and publish the script (not raw tenant data).

Recommended run order (a joiner must exist before mover/leaver):
**03 Joiner → 01 Mover → 02 Leaver → 04 Conditional Access → 05 PIM → 06 Access Review → 07 Sign-in Investigation → 08 Graph PowerShell**

## 3. One lab, start to finish (repeat 8 times)
1. Read the lab `README.md`, `TICKET.md`, `STEPS.md` fully first.
2. Check the licence note. If P1/P2 is required and unavailable, do the
   design steps, mark the lab "blocked on licence" in RESULTS.md, and move
   on — never fake a result.
3. Confirm lab tenant + test users only (docs/04). Write the expected end
   state in `RESULTS.md` BEFORE changing anything.
4. Follow STEPS.md in order, capturing every screenshot on
   `SCREENSHOT-CHECKLIST.md` with the exact filename. Save originals to
   Evidence-Private, redacted copies to `evidence/redacted/`.
5. Run the lab's read-only script; paste output into RESULTS.md.
6. Complete the verification table. Every row must Pass. If a row fails,
   fix it or record the failure honestly — a recorded failure you solved is
   stronger evidence than a clean-looking fake.
7. Write the conclusion in your own words. Set status = **Demo done** in the
   lab README and main README table.
8. Reset the lab (rollback section) and repeat WITHOUT notes using
   `REPEAT-CHECKLIST.md`. All checks pass again → **Repeat verified**.
9. Publish gate (section 5) → commit/push → LinkedIn post → status =
   **Published**, add date + post link to the main README table.

## 4. Evidence rules (summary — full version in docs/01)
Capture BEFORE, change, AFTER and log proof for every lab. Redact: tenant
ID, domain, object IDs, IP addresses, real names/emails, device IDs,
correlation IDs, passwords, MFA codes, Temporary Access Passes. Zoom-check
every redaction before committing.

## 5. Publish gate — first verified lab onwards
A lab may be published (GitHub push + LinkedIn) only when ALL are true:
- [ ] Status = Repeat verified
- [ ] Verification table all Pass, script output pasted
- [ ] Every checklist screenshot present, redacted, zoom-checked
- [ ] RESULTS.md conclusion in your own words, licence limits stated
- [ ] `git status` shows no CSVs, no unredacted images, no secrets
- [ ] Main README status table updated with date

Publish one lab at a time as each passes the gate — the first verified lab
goes out first; do not wait for all 8, and do not batch-claim unfinished labs.

## 6. GitHub and LinkedIn
- GitHub steps and exact commands: docs/02-GITHUB-PUBLISHING.md
- LinkedIn profile text + one post draft per lab: docs/03-LINKEDIN-PROOF-PLAN.md
  Post each draft only after that lab is Repeat verified and pushed, attach
  3–4 redacted screenshots, and link the lab folder.

## 7. Capture order — every lab

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Per-lab stage lists, exact filenames and showcase grouping: `docs/05-CAPTURE-GUIDE.md`. Each lab's SCREENSHOT-CHECKLIST.md follows the same order. Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.
