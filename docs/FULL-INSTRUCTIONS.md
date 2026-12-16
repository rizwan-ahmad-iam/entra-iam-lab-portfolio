# Microsoft Entra ID IAM Labs - Full Detailed Instructions

Planning materials only. No completed lab evidence is included. Follow the original lab numbering, starting with Lab 03 after Lab 0.


---

Source: [00-MASTER-INSTRUCTIONS.md](00-MASTER-INSTRUCTIONS.md)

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

---

Source: [01-EVIDENCE-AND-REDACTION-RULES.md](01-EVIDENCE-AND-REDACTION-RULES.md)

# Evidence and redaction rules

## Capture every lab the same way
BEFORE state → the change → AFTER state → log proof (audit/sign-in) →
script output. Filenames and order are fixed per lab in
SCREENSHOT-CHECKLIST.md so a reviewer can follow the story.

## Always redact before GitHub/LinkedIn
- Tenant ID, subscription IDs, object/principal IDs, correlation IDs
- Your tenant domain (show `lab.joiner01@<redacted>`)
- IP addresses, device IDs, precise location
- Real people's names, emails, photos, phone numbers
- Passwords (never capture), MFA codes, Temporary Access Passes, tokens
- Break-glass account name

## How to redact properly
Crop tight to the relevant blade first. Cover with solid black boxes in an
image editor, export as a NEW PNG, then open and zoom to 200% to confirm
nothing shows through. Never use translucent highlighter. Keep originals in
`Documents\Zee-IAM-Work\Evidence-Private\`, outside the repo.

## Never commit
Unredacted screenshots, raw CSV directory exports, .env files, certificates,
keys, or scripts containing secrets. `.gitignore` blocks common patterns,
but `git status` + opening every staged image is the real check.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

See `docs/05-CAPTURE-GUIDE.md` for the per-lab lists.

## Never capture for publishing

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

---

Source: [02-GITHUB-PUBLISHING.md](02-GITHUB-PUBLISHING.md)

# GitHub publishing

## Initial scaffold, no lab claims
The project lives in Documents/Zee-IAM-Work/GitHub/entra-iam-lab-portfolio. The separate Evidence-Private folder is never committed.

1. Confirm the intended GitHub account and authorized repository visibility. Sign in privately on GitHub; never paste credentials, MFA codes, or tokens into chat.
2. Create the repository named entra-iam-lab-portfolio with no GitHub-generated README, ignore file, or licence. The initial push contains only the reviewed, evidence-free scaffold, with all eight labs Planned. It does not publish a completed lab.
3. Review the exact staged contents with git status, git diff --cached --check and git diff --cached. Check filenames, image metadata if applicable, and commit author privacy. Attach the confirmed GitHub remote and push main. Open the repo and verify the README, eight lab directories, statuses and absence of raw evidence on the remote.
4. Do not change visibility or another repository if there is a naming collision. Reconfirm the target instead.

## Lab releases
Only after all publish-gate checks pass, update the lab and root README, review the staged redacted changes, commit and push that lab, then read the remote lab page back. LinkedIn requires approval for each exact post/profile edit. Set Published only when both GitHub proof and its approved LinkedIn post are live. Until then keep Repeat verified.

---

Source: [03-LINKEDIN-PROOF-PLAN.md](03-LINKEDIN-PROOF-PLAN.md)

# LinkedIn proof plan — 8 labs

> **DRAFT ONLY.** All eight labs are Planned. Replace each proof claim with the owner's verified observation and add only approved redacted screenshots and actual links. Do not post or edit the profile without approval of the exact change.

Rule: a lab appears on LinkedIn only after it is **Repeat verified** and
pushed to GitHub. Post them one at a time as each passes; the first verified
lab is the first post. Every post links its GitHub lab folder so anyone can
check the ticket, steps, verification and redacted evidence.

## Profile → Projects entry (add once the repo is public)
**Microsoft Entra ID IAM Lab Portfolio**
Hands-on labs in a Microsoft Entra ID lab tenant: joiner/mover/leaver user
lifecycle, Conditional Access (MFA), Privileged Identity Management,
access reviews, sign-in investigation and Microsoft Graph PowerShell
automation. Each lab includes the ticket, step-by-step build, verification
(including proving old/blocked access is really gone), redacted evidence
and interview notes. Status per lab is tracked honestly in the repo README:
Planned → Demo done → Repeat verified → Published.
Link: https://github.com/<YOUR-GITHUB-USERNAME>/entra-iam-lab-portfolio

## Featured section
Add the GitHub repo link to Featured once at least one lab is Published.

## Skills to link to the project (only ones a published lab proves)
Microsoft Entra ID · Identity and Access Management (IAM) · User Account
Administration · Conditional Access · Privileged Identity Management ·
Access Reviews · Microsoft Graph PowerShell

## Post drafts
### Lab 01 post — Mover — Department Transfer (post only when Repeat verified + pushed)
Department transfer (mover) in my Entra ID lab: removed Sales + CRM group access, added Finance + Finance Portal access, updated department/title, then verified the old access was actually gone in group membership and audit logs. Evidence and steps on GitHub: [link]

Attach: 3–4 best redacted screenshots from `labs/01-mover-department-transfer/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 02 post — Leaver — Offboarding (post only when Repeat verified + pushed)
Leaver offboarding in my Entra ID lab: disabled the account first, revoked sessions, removed all group access, kept the object for audit, then proved sign-in was blocked. Steps and redacted evidence: [link]

Attach: 3–4 best redacted screenshots from `labs/02-leaver-offboarding/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 03 post — Joiner — Onboarding (post only when Repeat verified + pushed)
Joiner onboarding in my Entra ID lab: created the starter account, gave app access through security groups only, registered MFA at first sign-in, and verified it in sign-in/audit logs. Full write-up: [link]

Attach: 3–4 best redacted screenshots from `labs/03-joiner-onboarding/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 04 post — Conditional Access — Require MFA (post only when Repeat verified + pushed)
Conditional Access lab: built a Require-MFA policy for a test group, validated it in report-only with What If and sign-in logs, excluded the break-glass account, then enabled it for test users only and proved MFA in the logs. Write-up: [link]

Attach: 3–4 best redacted screenshots from `labs/04-conditional-access-mfa/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 05 post — PIM — Eligible Admin Access (post only when Repeat verified + pushed)
PIM lab: made a test user eligible for a low-privilege admin role instead of permanently assigning it, activated with justification for a short window, verified the expiry, and checked the audit trail. Details: [link]

Attach: 3–4 best redacted screenshots from `labs/05-pim-eligible-admin/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 06 post — Access Review — Reviewer Decision to Removal (post only when Repeat verified + pushed)
Access review lab: reviewer approved two test users and denied one, results auto-applied, and I verified the denied user was actually removed from the group — decision plus proof, not decision alone. Write-up: [link]

Attach: 3–4 best redacted screenshots from `labs/06-access-review/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 07 post — Sign-in Investigation — Entra Logs (post only when Repeat verified + pushed)
Sign-in investigation lab: generated a failed then successful sign-in for a test user, read the error code and Conditional Access result in Entra logs, cross-checked audit logs, and wrote an evidence-based timeline. Details: [link]

Attach: 3–4 best redacted screenshots from `labs/07-signin-investigation/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

### Lab 08 post — Microsoft Graph PowerShell — Automation Report (post only when Repeat verified + pushed)
Microsoft Graph PowerShell lab: automated a read-only users/groups/app-access report with least-privilege scopes, spot-checked it against the portal, and published the script with a redacted sample only. Code: [link]

Attach: 3–4 best redacted screenshots from `labs/08-graph-powershell-automation/evidence/redacted/` (before, after, log proof). Hashtags: #MicrosoftEntraID #IAM #IdentityAndAccessManagement #CyberSecurity

## Combined post (only when all 8 are Published)
Completed my 8-lab Microsoft Entra ID IAM portfolio: joiner, mover and
leaver lifecycle, Conditional Access MFA, PIM just-in-time admin, access
review with verified removal, sign-in investigation, and Graph PowerShell
automation. Every lab has a ticket, exact steps, verification checks and
redacted evidence on GitHub: [repo link]. Built in a lab tenant to practise
IAM Analyst / Identity Operations work — feedback welcome.

## Never claim
Production/employer IAM experience from labs, certifications not held,
licence features your tenant did not have, or a lab that is still Planned.

## Showcase grouping

- Flagship Featured: Lab 01 Mover (before/after diagram, previous app denied, new app allowed).
- Joiner–Mover–Leaver case: Labs 03 + 01 + 02 as one story.
- Conditional Access proof: Lab 04.
- Governance proof: Lab 05 PIM + Lab 06 Access Review.
- Operations/automation proof: Lab 07 Sign-in Investigation + Lab 08 Graph PowerShell.

Every post uses evidence captured in order: Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

---

Source: [04-TENANT-SETUP-AND-SAFETY.md](04-TENANT-SETUP-AND-SAFETY.md)

# Tenant setup and safety

## Tenant
Use your own Microsoft 365 / Entra ID **lab tenant** (developer tenant or
trial) where you are admin. NEVER practise in an employer, university or
client tenant, and never on real people's accounts.

## Confirm feature entitlements before the lab

- Free: basic user and group operations and available portal audit/sign-in views. It does not establish that every step in Labs 01, 02, 03, 07 or 08 can be completed.
- Labs 01–03 and 06: group-based assignment to enterprise apps requires P1/P2; prove actual app access only with an authorized fictional test app and valid feature entitlement. Without it, run only the authorized available checks and record app proof as licence-blocked.
- Lab 04: Conditional Access requires P1 or an entitlement that includes it. Report-only and What If are not substitutes when the feature itself is unavailable.
- Labs 05–06: verify the applicable P2 or ID Governance feature entitlement before running PIM or access reviews; do not activate a trial without owner approval.
- Lab 07: portal sign-in logs and the Graph reporting API have different entitlements. If the Graph sign-in query is licence-blocked, document that separately from portal evidence. Actual Conditional Access scenarios require the policy entitlement.
- Lab 08: user/group reporting does not prove group-to-app access. Check the lab app and assignment licensing independently.

Sources: [Enterprise app assignment](https://learn.microsoft.com/en-us/entra/identity/enterprise-apps/assign-user-or-group-access-portal), [Entra licensing](https://learn.microsoft.com/en-us/entra/fundamentals/licensing), [Graph reporting prerequisites](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/howto-configure-prerequisites-for-reporting-api).

## Naming convention (used across all labs)
- Users: `lab.joiner01`, `lab.mover01`, `lab.leaver01`, `lab.pim01`,
  `lab.signin01`, `lab.review-remove01`
- Groups: `LAB-Sales-Users`, `LAB-Finance-Users`, `LAB-App-CRM-Users`,
  `LAB-App-FinancePortal-Users`, `LAB-CA-Test-Users`,
  `LAB-AccessReview-Test`
- Policy: `LAB-CA-Require-MFA-TestUsers`

## Safety rules
1. Break-glass/emergency admin exists, is excluded from Conditional Access,
   and its name never appears in published evidence.
2. Conditional Access lab policy scopes to the test group only — never
   All users.
3. PIM lab uses a low-privilege role — never Global Administrator.
4. Leaver lab disables and revokes before any deletion discussion.
5. Passwords/MFA codes/TAPs are never screenshotted or committed.
6. Check the tenant name in the portal before every change.

---

Source: [05-CAPTURE-GUIDE.md](05-CAPTURE-GUIDE.md)

# Capture guide — every lab, same order

For every lab, capture evidence in this order: **Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

No stage is skipped. If a stage cannot be tested (licence, no test app,
unsafe to test), write that in **Limits/lesson** instead of faking it.

**Never capture for publishing:** passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Showcase grouping (LinkedIn/GitHub)
- **Flagship Featured:** Lab 01 Mover before/after diagram + denied/allowed proof.
- **Joiner–Mover–Leaver case:** Labs 03 + 01 + 02 together.
- **Conditional Access proof:** Lab 04.
- **Governance proof:** Lab 05 PIM + Lab 06 Access Review.
- **Operations/automation proof:** Lab 07 Sign-in Investigation + Lab 08 Graph PowerShell.

## Per-lab capture lists

### Lab 01 — Mover Department Transfer
Showcase: Flagship LinkedIn Featured proof; also part of the Joiner–Mover–Leaver case.

**Creating/setup**
- `01-creating-groups-apps.png` — Previous/new groups, previous/new apps, Assignment required = Yes on both apps, group-to-app assignments, fictional mover in previous group only.
**Before**
- `02-before-membership.png` — Membership: previous group YES, new group NO.
- `03-before-previous-app-allowed.png` — Fresh sign-in (private window): previous app ALLOWED.
- `04-before-new-app-denied.png` — Fresh sign-in: new app DENIED.
**During change**
- `05-during-removal-addition.png` — Removal from previous group + addition to new group, confirmation screens, timestamp noted in RESULTS.md.
**After**
- `06-after-membership.png` — Membership: previous NO, new YES; department/title updated.
- `07-after-previous-app-denied.png` — Fresh sign-in: previous app now DENIED.
- `08-after-new-app-allowed.png` — Fresh sign-in: new app now ALLOWED.
**Logs/verification**
- `09-logs-audit-signin.png` — Audit log for group changes + sign-in results; script output in RESULTS.md.
- `10-showcase-before-after-diagram.png` — Before/after diagram (previous access removed, new access added). No IDs/domain.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — What was not tested (e.g. no real apps = group-level only), licence limits, lesson learned.

### Lab 02 — Leaver Offboarding
Showcase: Joiner–Mover–Leaver case.

**Creating/setup**
- `01-creating-leaver-assignments.png` — Fictional leaver enabled, with groups, app assignments and role assignments listed.
**Before**
- `02-before-enabled-access.png` — Account enabled, assignments present, successful sign-in/app access.
**During change**
- `03-during-disable-revoke.png` — Disable account + revoke sessions/tokens, confirmations, timestamp.
- `04-during-removals.png` — Remove groups, app assignments and roles.
**After**
- `05-after-disabled-empty.png` — Account disabled; groups/apps/roles empty or leaver absent.
- `06-after-signin-fails.png` — Fresh sign-in FAILS (account disabled/blocked message, no password visible).
**Logs/verification**
- `07-logs-audit-failed-signin.png` — Audit log for disable/revoke/removals + failed sign-in log; script output in RESULTS.md.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — Retention/deletion policy note, what a real leaver process adds (mailbox, devices, licences), lesson.

### Lab 03 — Joiner Onboarding
Showcase: Joiner–Mover–Leaver case + GitHub.

**Creating/setup**
- `01-creating-starter-design.png` — Fictional starter design: department/job title, correct groups, app access list, and access that must NOT be granted.
**Before**
- `02-before-user-absent.png` — User absent, or present without department group/app access.
**During change**
- `03-during-user-creation.png` — User creation, temporary password NOT visible, require-change on.
- `04-during-groups-licence-mfa.png` — Group additions, licence assignment if tested, MFA registration requirement.
**After**
- `05-after-enabled-groups-only.png` — User enabled, correct groups only, no direct app assignments.
- `06-after-signin-mfa-app-allowed.png` — Fresh sign-in succeeds with MFA; department app ALLOWED.
- `07-after-unrelated-app-denied.png` — Unrelated app DENIED (least-privilege proof).
**Logs/verification**
- `08-logs-audit-signin.png` — Audit/sign-in logs + least-privilege explanation in RESULTS.md; script output pasted.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — Licence limits, what day-one provisioning adds in real life, lesson.

### Lab 04 — Conditional Access Mfa
Showcase: Conditional Access proof.

**Creating/setup**
- `01-creating-policy-design.png` — Policy purpose, included test users/groups, excluded break-glass account/group (name redacted), target apps, Require MFA grant control.
**Before**
- `02-before-behaviour-whatif.png` — Sign-in behaviour before policy + What If expected result.
**During change**
- `03-during-assignments-targets.png` — Policy assignments, target resources, conditions.
- `04-during-grant-whatif-enable.png` — Grant controls, What If result, report-only check, enablement confirmation.
**After**
- `05-after-mfa-prompt-success.png` — Fresh sign-in shows MFA prompt, successful sign-in after MFA (no codes).
- `06-after-breakglass-exclusion.png` — Break-glass exclusion verified by scope/What If — do NOT sign in as break-glass for evidence.
**Logs/verification**
- `07-logs-policy-applied.png` — Sign-in log: policy applied, MFA satisfied; script output in RESULTS.md.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — P1 licence note, scope limits (test group only), lockout/rollback lesson.

### Lab 05 — Pim Eligible Admin
Showcase: Governance proof, shown with Access Review.

**Creating/setup**
- `01-creating-role-design.png` — Role chosen, why it is least privilege, eligible duration, justification/approval/MFA settings.
**Before**
- `02-before-eligible-not-active.png` — Eligible assignment present, active role ABSENT, privileged access unavailable if safely testable.
**During change**
- `03-during-activation-request.png` — Activation request with fictional justification, approval if configured, start/end time.
**After**
- `04-after-active-window.png` — Role active during the window, with end time visible.
- `05-after-inactive-expired.png` — Role inactive/expired after duration or deactivation — state which; never claim expiry if you deactivated.
**Logs/verification**
- `06-logs-pim-audit.png` — PIM activation/audit record + expiry proof; script output or licence block recorded.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — P2 licence note, approval limits in a one-person lab, lesson.

### Lab 06 — Access Review
Showcase: Governance proof, shown with PIM.

**Creating/setup**
- `01-creating-review-design.png` — Group under review, business purpose, fictional reviewer, schedule, auto-apply setting.
**Before**
- `02-before-members-access.png` — Membership including fictional user who should be denied; app access allowed if safely testable.
**During change**
- `03-during-review-decisions.png` — Review started; reviewer approves correct user, denies incorrect user, both with justification; results applied.
**After**
- `04-after-actual-membership.png` — Actual membership checked: denied user ABSENT, approved user present.
- `05-after-denied-app-fails.png` — Denied user's fresh app access FAILS.
**Logs/verification**
- `06-logs-review-audit.png` — Review result + audit log of removal; script output in RESULTS.md.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — P2/governance licence note, reviewer-independence limit, lesson.

### Lab 07 — Signin Investigation
Showcase: Operations/troubleshooting proof, shown with Graph automation.

**Creating/setup**
- `01-creating-test-scenarios.png` — Controlled scenarios planned: success, failure, MFA required, Conditional Access grant/block, disabled leaver attempt.
**Before**
- `02-before-scenario-times.png` — Scenario list with planned UK times for log correlation (in RESULTS.md).
**During change**
- `03-during-signin-results.png` — Each sign-in result screen, no passwords/codes, timestamp noted per event.
**After**
- `04-after-signin-log-filtered.png` — Sign-in log filtered to fictional user/time.
**Logs/verification**
- `05-logs-detail-policy-auth.png` — Log detail: result, error code, policy applied, authentication/MFA requirement; audit cross-check.
- `06-showcase-timeline.png` — Investigation timeline: event → evidence → conclusion → next action.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — Log retention limits (Free vs P1/P2), scenarios not testable, lesson.

### Lab 08 — Graph Powershell Automation
Showcase: Automation proof, shown with Sign-in Investigation.

**Creating/setup**
- `01-creating-script-design.png` — Script purpose, required Graph scopes, least-privilege reason, fictional test users/groups/apps, expected report columns.
**Before**
- `02-before-manual-problem.png` — Manual problem the script solves + expected output (counts/columns) written before running.
**During change**
- `03-during-powershell-run.png` — PowerShell run + output summary; tenant IDs, real emails, tokens and secrets hidden.
**After**
- `04-after-sanitised-report.png` — Sanitised fictional CSV/report sample only (full CSV stays private).
- `05-after-error-handling-portal-check.png` — Error-handling behaviour + portal sample check proving report matches membership/assignments.
**Logs/verification**
- `06-logs-script-readme-sample.png` — GitHub script + README (scopes/usage/safety) + sample fictional report committed; disconnect confirmed.
**Limits/lesson**
- `RESULTS.md — Limits and lesson` — Scope/licence limits, scheduling safely (managed identity, not personal password), lesson.

---

Source: [README.md](../labs/03-joiner-onboarding/README.md)

# Lab 03 — Joiner — Onboarding

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Onboard a new starter end to end: account, attributes, group-based app access, MFA registration and a verified first sign-in.

**Skills shown:** User lifecycle (joiner), group-based provisioning, MFA registration, least privilege

**Licence note:** Free covers basic users, groups, and available MFA. Group-based enterprise app assignment requires P1/P2; any app or optional workload-licence check is separate.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Verify-Joiner.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Joiner–Mover–Leaver case + GitHub.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

---

Source: [TICKET.md](../labs/03-joiner-onboarding/TICKET.md)

# Ticket — Lab 03: Joiner — Onboarding

    REQ-LAB-003 — New starter. Create Lab Joiner 01 (Finance Assistant, Finance department, UK), add Finance group + Finance Portal app access via groups only, ensure MFA registration at first sign-in, verify access. No direct app assignments.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Account created correctly | Name, department, title, usage location correct; enabled | ☐ Pass ☐ Fail |
| Access via groups only | Two LAB-Finance* groups; no direct app assignment | ☐ Pass ☐ Fail |
| MFA registered | Authentication methods shows a registered method | ☐ Pass ☐ Fail |
| First sign-in works | Successful sign-in, password changed, MFA satisfied in log | ☐ Pass ☐ Fail |
| Auditable | Creation + group adds in audit log | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/03-joiner-onboarding/STEPS.md)

# Steps — Lab 03: Joiner — Onboarding

    ## Before you start
    - New test user to create: `lab.joiner01`, Department = Finance, Job title = Finance Assistant, Usage location = United Kingdom.
- Groups ready: `LAB-Finance-Users`, `LAB-App-FinancePortal-Users`.
- A private/incognito window and an authenticator app (or other MFA method your tenant allows) for the first sign-in test.
- Decide the temporary password handling now: it is never screenshotted, never committed, and 'require change at next sign-in' stays on.
    - Licence: Entra ID Free for user/groups/MFA. A licence (e.g. Microsoft 365) is optional; record honestly if none was available.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Create the user: Users > New user > Create new user. Display name, username lab.joiner01, Department/Job title/Usage location as above, Account enabled = Yes, temporary password with 'require change' on. Screenshot the filled form BEFORE saving, password hidden.
2. Screenshot the created profile. Record the UPN in RESULTS.md with the domain redacted for GitHub (lab.joiner01@<redacted>).
3. Add group access only: Groups > Add memberships > LAB-Finance-Users + LAB-App-FinancePortal-Users. Screenshot.
4. Check app assignment path: Enterprise applications > [Finance test app] > Users and groups shows the group, not the individual user. Screenshot or record group-level-only honestly.
5. Licence step: assign a licence only if your lab tenant has a spare one; screenshot Licenses blade or write 'no licence available in lab tenant — access verified at group/app level'.
6. First sign-in test: private window > sign in as lab.joiner01 > change password > register MFA when prompted. Screenshot MFA registration success and the landing page, no codes/passwords visible.
7. Verify authentication methods: Users > lab.joiner01 > Authentication methods shows the registered method. Screenshot with method details redacted.
8. Verify in logs: Audit logs show user creation + group adds; Sign-in logs show the successful first sign-in with MFA satisfied. Screenshot.
9. Run `scripts/Verify-Joiner.ps1`; paste output into RESULTS.md.
10. Close TICKET.md: account ready, access given, MFA status, evidence list.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Account created correctly | Name, department, title, usage location correct; enabled | ☐ Pass ☐ Fail |
| Access via groups only | Two LAB-Finance* groups; no direct app assignment | ☐ Pass ☐ Fail |
| MFA registered | Authentication methods shows a registered method | ☐ Pass ☐ Fail |
| First sign-in works | Successful sign-in, password changed, MFA satisfied in log | ☐ Pass ☐ Fail |
| Auditable | Creation + group adds in audit log | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Disable lab.joiner01 and remove groups to reset the lab. Delete only after you have exported/kept the evidence you need.

    ## Risk this lab teaches
    Direct per-user app assignments do not scale and are forgotten at mover/leaver time. Group-based access is the control. Temporary passwords must never appear in evidence.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Write the must-not-grant list in Creating, then prove it with the unrelated-app-denied test in After.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-Joiner.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -GroupId $ApprovedAndExcludedGroupIds
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/03-joiner-onboarding/SCREENSHOT-CHECKLIST.md)

# Screenshot checklist — capture in this order

**Creating/setup → Before → During change → After → Logs/verification → Limits/lesson**

Showcase: Joiner–Mover–Leaver case + GitHub.

Save redacted images in `evidence/redacted/` with the exact filenames.
Originals stay private outside the repo.

**Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.**

## Creating/setup

- [ ] `evidence/redacted/01-creating-starter-design.png` — Fictional starter design: department/job title, correct groups, app access list, and access that must NOT be granted.
## Before

- [ ] `evidence/redacted/02-before-user-absent.png` — User absent, or present without department group/app access.
## During change

- [ ] `evidence/redacted/03-during-user-creation.png` — User creation, temporary password NOT visible, require-change on.
- [ ] `evidence/redacted/04-during-groups-licence-mfa.png` — Group additions, licence assignment if tested, MFA registration requirement.
## After

- [ ] `evidence/redacted/05-after-enabled-groups-only.png` — User enabled, correct groups only, no direct app assignments.
- [ ] `evidence/redacted/06-after-signin-mfa-app-allowed.png` — Fresh sign-in succeeds with MFA; department app ALLOWED.
- [ ] `evidence/redacted/07-after-unrelated-app-denied.png` — Unrelated app DENIED (least-privilege proof).
## Logs/verification

- [ ] `evidence/redacted/08-logs-audit-signin.png` — Audit/sign-in logs + least-privilege explanation in RESULTS.md; script output pasted.
## Limits/lesson

- [ ] `RESULTS.md — Limits and lesson` — Licence limits, what day-one provisioning adds in real life, lesson.

## Final check before commit
- [ ] Stages captured in order, none skipped silently
- [ ] Every image opened and zoomed — redaction cannot be seen through
- [ ] No passwords/codes/secrets/tokens/IDs/real emails anywhere
- [ ] Limits/lesson written honestly in RESULTS.md

---

Source: [RESULTS.md](../labs/03-joiner-onboarding/RESULTS.md)

# Results — Lab 03: Joiner — Onboarding

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Account created correctly | Name, department, title, usage location correct; enabled | NOT RUN |
| Access via groups only | Two LAB-Finance* groups; no direct app assignment | NOT RUN |
| MFA registered | Authentication methods shows a registered method | NOT RUN |
| First sign-in works | Successful sign-in, password changed, MFA satisfied in log | NOT RUN |
| Auditable | Creation + group adds in audit log | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-starter-design.png` — Fictional starter design: department/job title, correct groups, app access list, and access that must NOT be granted.
- [ ] `evidence/redacted/02-before-user-absent.png` — User absent, or present without department group/app access.
- [ ] `evidence/redacted/03-during-user-creation.png` — User creation, temporary password NOT visible, require-change on.
- [ ] `evidence/redacted/04-during-groups-licence-mfa.png` — Group additions, licence assignment if tested, MFA registration requirement.
- [ ] `evidence/redacted/05-after-enabled-groups-only.png` — User enabled, correct groups only, no direct app assignments.
- [ ] `evidence/redacted/06-after-signin-mfa-app-allowed.png` — Fresh sign-in succeeds with MFA; department app ALLOWED.
- [ ] `evidence/redacted/07-after-unrelated-app-denied.png` — Unrelated app DENIED (least-privilege proof).
- [ ] `evidence/redacted/08-logs-audit-signin.png` — Audit/sign-in logs + least-privilege explanation in RESULTS.md; script output pasted.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/03-joiner-onboarding/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 03: Joiner — Onboarding

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Direct per-user app assignments do not scale and are forgotten at mover/leaver time. Group-based access is the control. Temporary passwords must never appear in evidence.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/03-joiner-onboarding/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 03: Joiner — Onboarding

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Why give app access through groups, not directly to the user?
2. What is a Temporary Access Pass and when would you use one?
3. What must be ready before day one for a real joiner?
4. How do you verify MFA is really registered, not just prompted?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Verify-Joiner.ps1](../labs/03-joiner-onboarding/scripts/Verify-Joiner.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, GroupMember.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName,
 [Parameter(Mandatory)][guid[]]$GroupId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'GroupMember.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$u = Get-MgUser -UserId $UserPrincipalName -Property Id,DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
if (-not $u.Id) { throw 'Expected fictional user not found.' }
$u | Select-Object DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
foreach ($group in $GroupId) {
 $g = Get-MgGroup -GroupId $group -Property Id,DisplayName,Visibility
 if (-not $g.Id -or $g.DisplayName -notlike 'LAB-*' -or $g.Visibility -eq 'HiddenMembership') { throw 'Refusing missing, non-lab or hidden-membership group.' }
 $members = @(Get-MgGroupMember -GroupId $g.Id -All)
 [pscustomobject]@{ Group=$g.DisplayName; DirectMember=($u.Id -in $members.Id) }
}
# MFA and successful sign-in are separate portal checks; no authentication-method scope requested.
~~~

---

Source: [README.md](../labs/01-mover-department-transfer/README.md)

# Lab 01 — Mover — Department Transfer

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Move a test user from Sales to Finance: remove every old-department access, add only the new-department access, then prove both sides.

**Skills shown:** User lifecycle (mover), group-based access, privilege-creep prevention, audit-log verification

**Licence note:** Free covers direct user/group operations. Group-based enterprise app assignment requires P1/P2; no effective app-access result without authorized lab apps and a fresh app test.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Verify-Mover.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Flagship LinkedIn Featured proof; also part of the Joiner–Mover–Leaver case.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

---

Source: [TICKET.md](../labs/01-mover-department-transfer/TICKET.md)

# Ticket — Lab 01: Mover — Department Transfer

    INC-LAB-001 — Department transfer. Lab Mover 01 moves from Sales to Finance effective today. Remove Sales group and CRM app access, add Finance group and Finance Portal app access, update department/job title, and confirm no old access remains.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Old Sales group removed | Groups list has no LAB-Sales-Users | ☐ Pass ☐ Fail |
| Old CRM app access removed | No LAB-App-CRM-Users membership / no CRM assignment for user | ☐ Pass ☐ Fail |
| New Finance access present | LAB-Finance-Users + LAB-App-FinancePortal-Users present | ☐ Pass ☐ Fail |
| Attributes updated | Department = Finance, Job title = Finance Assistant | ☐ Pass ☐ Fail |
| Change is auditable | Audit log shows remove + add with actor and time | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/01-mover-department-transfer/STEPS.md)

# Steps — Lab 01: Mover — Department Transfer

    ## Before you start
    - Test user: `lab.mover01` (display name: Lab Mover 01), Department = Sales, Job title = Sales Assistant.
- Security groups: `LAB-Sales-Users`, `LAB-Finance-Users`, `LAB-App-CRM-Users`, `LAB-App-FinancePortal-Users`.
- Before starting: `lab.mover01` is a member of `LAB-Sales-Users` and `LAB-App-CRM-Users` only.
- If you have test enterprise apps, assign `LAB-App-CRM-Users` to the CRM test app and `LAB-App-FinancePortal-Users` to the Finance test app. If not, group membership itself is the access evidence — say so honestly in RESULTS.md.
    - Licence: Microsoft Entra ID Free is enough for users/groups. App assignment needs an enterprise app you control; a group assigned to a test app is enough.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: Entra admin centre > Users > lab.mover01 > Groups. Screenshot the two Sales/CRM memberships. Also screenshot Profile showing Department = Sales.
2. Write the expected end state in RESULTS.md before changing anything: member of LAB-Finance-Users + LAB-App-FinancePortal-Users; NOT a member of LAB-Sales-Users or LAB-App-CRM-Users; Department = Finance.
3. Remove old access first: Users > lab.mover01 > Groups > select LAB-Sales-Users > Remove. Repeat for LAB-App-CRM-Users. Note the exact time (UK time) for the audit-log check.
4. Add new access: Groups > Add memberships > LAB-Finance-Users and LAB-App-FinancePortal-Users.
5. Update identity attributes: Users > lab.mover01 > Edit properties > Department = Finance, Job title = Finance Assistant. Save.
6. Wait 2–5 minutes for propagation. Refresh the Groups blade. Screenshot the final memberships and Profile.
7. Verify app access: Enterprise applications > [test app] > Users and groups. Confirm the Finance group is assigned to the Finance app and the Sales/CRM group no longer gives this user the CRM app. Screenshot. If you have no test apps, record 'group-level verification only' in RESULTS.md instead of claiming app testing.
8. Verify in logs: Monitoring & health > Audit logs. Filter Activity = Add member to group / Remove member from group, Target = lab.mover01. Screenshot the remove + add entries with timestamps.
9. Run `scripts/Verify-Mover.ps1` (read-only) and save its output to RESULTS.md. It must show the two Finance groups and must NOT show the two Sales/CRM groups.
10. Close the ticket in TICKET.md: what changed, verification result, evidence filenames, time completed.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Old Sales group removed | Groups list has no LAB-Sales-Users | ☐ Pass ☐ Fail |
| Old CRM app access removed | No LAB-App-CRM-Users membership / no CRM assignment for user | ☐ Pass ☐ Fail |
| New Finance access present | LAB-Finance-Users + LAB-App-FinancePortal-Users present | ☐ Pass ☐ Fail |
| Attributes updated | Department = Finance, Job title = Finance Assistant | ☐ Pass ☐ Fail |
| Change is auditable | Audit log shows remove + add with actor and time | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Remove the two Finance groups, re-add the two Sales/CRM groups, set Department back to Sales. Record the rollback in RESULTS.md if you use it.

    ## Risk this lab teaches
    Privilege creep: movers are where old access is most often forgotten. Removing old access before adding new access, then verifying absence (not just presence), is the control.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Set Assignment required = Yes on both test enterprise apps, otherwise app denied/allowed tests prove nothing.
- Use a fresh private-window sign-in for every allowed/denied test; cached sessions hide the real result.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-Mover.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -GroupId $NamedOldAndNewGroupIds
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/01-mover-department-transfer/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/01-mover-department-transfer/RESULTS.md)

# Results — Lab 01: Mover — Department Transfer

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Old Sales group removed | Groups list has no LAB-Sales-Users | NOT RUN |
| Old CRM app access removed | No LAB-App-CRM-Users membership / no CRM assignment for user | NOT RUN |
| New Finance access present | LAB-Finance-Users + LAB-App-FinancePortal-Users present | NOT RUN |
| Attributes updated | Department = Finance, Job title = Finance Assistant | NOT RUN |
| Change is auditable | Audit log shows remove + add with actor and time | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-groups-apps.png` — Previous/new groups, previous/new apps, Assignment required = Yes on both apps, group-to-app assignments, fictional mover in previous group only.
- [ ] `evidence/redacted/02-before-membership.png` — Membership: previous group YES, new group NO.
- [ ] `evidence/redacted/03-before-previous-app-allowed.png` — Fresh sign-in (private window): previous app ALLOWED.
- [ ] `evidence/redacted/04-before-new-app-denied.png` — Fresh sign-in: new app DENIED.
- [ ] `evidence/redacted/05-during-removal-addition.png` — Removal from previous group + addition to new group, confirmation screens, timestamp noted in RESULTS.md.
- [ ] `evidence/redacted/06-after-membership.png` — Membership: previous NO, new YES; department/title updated.
- [ ] `evidence/redacted/07-after-previous-app-denied.png` — Fresh sign-in: previous app now DENIED.
- [ ] `evidence/redacted/08-after-new-app-allowed.png` — Fresh sign-in: new app now ALLOWED.
- [ ] `evidence/redacted/09-logs-audit-signin.png` — Audit log for group changes + sign-in results; script output in RESULTS.md.
- [ ] `evidence/redacted/10-showcase-before-after-diagram.png` — Before/after diagram (previous access removed, new access added). No IDs/domain.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/01-mover-department-transfer/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 01: Mover — Department Transfer

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Privilege creep: movers are where old access is most often forgotten. Removing old access before adding new access, then verifying absence (not just presence), is the control.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/01-mover-department-transfer/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 01: Mover — Department Transfer

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Why is a mover riskier than a joiner?
2. How do you prove old access is gone, not just that new access was added?
3. What would you do if the user still needs old access for two weeks? (Time-bound exception, approval, expiry date, review.)
4. Which logs prove who made the change and when?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Verify-Mover.ps1](../labs/01-mover-department-transfer/scripts/Verify-Mover.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, GroupMember.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName,
 [Parameter(Mandatory)][guid[]]$GroupId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'GroupMember.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$u = Get-MgUser -UserId $UserPrincipalName -Property Id,DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
if (-not $u.Id) { throw 'Expected fictional user not found.' }
$u | Select-Object DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
foreach ($group in $GroupId) {
 $g = Get-MgGroup -GroupId $group -Property Id,DisplayName,Visibility
 if (-not $g.Id -or $g.DisplayName -notlike 'LAB-*' -or $g.Visibility -eq 'HiddenMembership') { throw 'Refusing missing, non-lab or hidden-membership group.' }
 $members = @(Get-MgGroupMember -GroupId $g.Id -All)
 [pscustomobject]@{ Group=$g.DisplayName; DirectMember=($u.Id -in $members.Id) }
}
~~~

---

Source: [README.md](../labs/02-leaver-offboarding/README.md)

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

---

Source: [TICKET.md](../labs/02-leaver-offboarding/TICKET.md)

# Ticket — Lab 02: Leaver — Offboarding

    INC-LAB-002 — Leaver. Lab Leaver 01 leaves today. Disable the account, revoke active sessions, remove all group/app access, keep the object for audit/retention, and confirm sign-in is blocked.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Account disabled | AccountEnabled = False | ☐ Pass ☐ Fail |
| Sessions revoked | Revoke sessions completed before group removal finished | ☐ Pass ☐ Fail |
| Group/app access removed | No LAB-* memberships remain | ☐ Pass ☐ Fail |
| Sign-in blocked | Private-window sign-in fails with account-disabled message | ☐ Pass ☐ Fail |
| Object retained | User still exists (not deleted) for audit/retention | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/02-leaver-offboarding/STEPS.md)

# Steps — Lab 02: Leaver — Offboarding

    ## Before you start
    - Test user: `lab.leaver01`, enabled, member of `LAB-Sales-Users` and `LAB-App-CRM-Users`.
- You know the test user's password and can sign in as them in a private/incognito window before the lab (proves the 'before' state).
- Never use a real person's account for this lab.
    - Licence: Entra ID Free is enough. Licence removal needs a licence assigned to the test user (optional).
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: screenshot profile (Account enabled = Yes) and groups. Sign in as lab.leaver01 in a private window and screenshot the successful landing page, no password visible.
2. Disable first: Users > lab.leaver01 > Edit properties > Account enabled = No (or Block sign-in). Save. Note the time. Screenshot.
3. Revoke sessions: Users > lab.leaver01 > Revoke sessions. This invalidates refresh tokens so existing sessions cannot silently continue. Screenshot the confirmation.
4. Remove access: Groups blade > remove every LAB-* group. Then Enterprise applications assignments if any were direct (not via group). Screenshot empty/remaining memberships.
5. Remove licences if assigned: Users > lab.leaver01 > Licenses > remove. Record 'no licence assigned' honestly if none.
6. Do NOT delete the user. Write in RESULTS.md why: retention, audit, mailbox/data handover and accidental-deletion recovery come before deletion, per company policy.
7. Verify blocked sign-in: private window, try to sign in as lab.leaver01. Screenshot the blocked/disabled message, password field empty/hidden.
8. Verify in logs: Sign-in logs filtered to lab.leaver01 show the failed/blocked attempt; Audit logs show disable + group removals. Screenshot.
9. Run `scripts/Verify-Leaver.ps1` and paste output into RESULTS.md: AccountEnabled = False and no LAB-* groups.
10. Close TICKET.md with times, evidence list and retention note.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Account disabled | AccountEnabled = False | ☐ Pass ☐ Fail |
| Sessions revoked | Revoke sessions completed before group removal finished | ☐ Pass ☐ Fail |
| Group/app access removed | No LAB-* memberships remain | ☐ Pass ☐ Fail |
| Sign-in blocked | Private-window sign-in fails with account-disabled message | ☐ Pass ☐ Fail |
| Object retained | User still exists (not deleted) for audit/retention | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Re-enable the account and re-add groups only if this was a lab reset. In real life a leaver rollback needs manager/HR approval — write that in RESULTS.md.

    ## Risk this lab teaches
    Disabling without revoking sessions can leave existing tokens working until expiry. Deleting immediately can break retention, eDiscovery and recovery.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- List role assignments in Creating and remove them in During — a leaver with a leftover role is a failed lab.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-Leaver.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -GroupId $AllInScopeLabGroupIds
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/02-leaver-offboarding/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/02-leaver-offboarding/RESULTS.md)

# Results — Lab 02: Leaver — Offboarding

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Account disabled | AccountEnabled = False | NOT RUN |
| Sessions revoked | Revoke sessions completed before group removal finished | NOT RUN |
| Group/app access removed | No LAB-* memberships remain | NOT RUN |
| Sign-in blocked | Private-window sign-in fails with account-disabled message | NOT RUN |
| Object retained | User still exists (not deleted) for audit/retention | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-leaver-assignments.png` — Fictional leaver enabled, with groups, app assignments and role assignments listed.
- [ ] `evidence/redacted/02-before-enabled-access.png` — Account enabled, assignments present, successful sign-in/app access.
- [ ] `evidence/redacted/03-during-disable-revoke.png` — Disable account + revoke sessions/tokens, confirmations, timestamp.
- [ ] `evidence/redacted/04-during-removals.png` — Remove groups, app assignments and roles.
- [ ] `evidence/redacted/05-after-disabled-empty.png` — Account disabled; groups/apps/roles empty or leaver absent.
- [ ] `evidence/redacted/06-after-signin-fails.png` — Fresh sign-in FAILS (account disabled/blocked message, no password visible).
- [ ] `evidence/redacted/07-logs-audit-failed-signin.png` — Audit log for disable/revoke/removals + failed sign-in log; script output in RESULTS.md.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/02-leaver-offboarding/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 02: Leaver — Offboarding

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Disabling without revoking sessions can leave existing tokens working until expiry. Deleting immediately can break retention, eDiscovery and recovery.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/02-leaver-offboarding/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 02: Leaver — Offboarding

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Disable vs delete — which first and why?
2. Why revoke sessions as a separate step?
3. What else does a real leaver process cover? (Mailbox, files, devices, MFA methods, licences, manager handover.)
4. How do you prove the leaver can no longer sign in?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Verify-Leaver.ps1](../labs/02-leaver-offboarding/scripts/Verify-Leaver.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, GroupMember.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName,
 [Parameter(Mandatory)][guid[]]$GroupId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'GroupMember.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$u = Get-MgUser -UserId $UserPrincipalName -Property Id,DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
if (-not $u.Id) { throw 'Expected fictional user not found.' }
$u | Select-Object DisplayName,Department,JobTitle,UsageLocation,AccountEnabled
foreach ($group in $GroupId) {
 $g = Get-MgGroup -GroupId $group -Property Id,DisplayName,Visibility
 if (-not $g.Id -or $g.DisplayName -notlike 'LAB-*' -or $g.Visibility -eq 'HiddenMembership') { throw 'Refusing missing, non-lab or hidden-membership group.' }
 $members = @(Get-MgGroupMember -GroupId $g.Id -All)
 [pscustomobject]@{ Group=$g.DisplayName; DirectMember=($u.Id -in $members.Id) }
}
# Scope is the named groups only. Check sessions, role/app assignments and blocked sign-in separately.
~~~

---

Source: [README.md](../labs/04-conditional-access-mfa/README.md)

# Lab 04 — Conditional Access — Require MFA

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Require MFA for a test group with a Conditional Access policy, safely: report-only first, What If check, then enable for test users only.

**Skills shown:** Conditional Access, report-only rollout, break-glass exclusion, sign-in log analysis

**Licence note:** Conditional Access requires Entra ID P1 or equivalent entitlement. If unavailable, write the design; do not claim live report-only, What If, or enforcement.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Get-CAPolicy.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Conditional Access proof.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

---

Source: [TICKET.md](../labs/04-conditional-access-mfa/TICKET.md)

# Ticket — Lab 04: Conditional Access — Require MFA

    CHG-LAB-004 — Require MFA for LAB-CA-Test-Users on cloud apps. Roll out in report-only, validate with What If and sign-in logs, then enable for the test group only. Break-glass account excluded. Rollback: policy Off.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Scoped safely | Only LAB-CA-Test-Users included; break-glass excluded | ☐ Pass ☐ Fail |
| Report-only validated | What If + report-only log checked before enabling | ☐ Pass ☐ Fail |
| MFA enforced | Test sign-in prompted for MFA when policy On | ☐ Pass ☐ Fail |
| Log proves it | Sign-in log Conditional Access result = Success | ☐ Pass ☐ Fail |
| Rollback known | Policy can be set Off; recorded in ticket | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/04-conditional-access-mfa/STEPS.md)

# Steps — Lab 04: Conditional Access — Require MFA

    ## Before you start
    - Test group: `LAB-CA-Test-Users` containing only lab test users (e.g. lab.joiner01). NEVER scope this lab policy to All users.
- Break-glass/emergency admin account exists and will be EXCLUDED from the policy. Write its name in your private notes only, redacted in evidence.
- One test user with MFA registered and, if possible, one without, to see both outcomes.
- Know your rollback before you start: set policy state to Off.
    - Licence: Conditional Access needs Microsoft Entra ID P1 (or a trial / Microsoft 365 Business Premium). If your tenant has no P1, do the design + report-only steps your tenant allows and mark the lab 'blocked on licence' honestly — do not fake the result.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Design first in RESULTS.md: who (LAB-CA-Test-Users), what (cloud apps — name the test app if you scope narrowly), grant (Require MFA), exclusions (break-glass), state plan (Report-only -> On).
2. Create policy: Protection > Conditional Access > Policies > New policy. Name: `LAB-CA-Require-MFA-TestUsers`. Assignments: Users = LAB-CA-Test-Users, Exclude = break-glass account. Target resources = the test cloud app (or All cloud apps ONLY because scope is the test group — state which you chose and why). Grant = Require multifactor authentication. Enable policy = Report-only. Screenshot each blade (`01-policy-assignments.png`, `02-policy-grant.png`, `03-report-only.png`).
3. What If: Conditional Access > What If > test user + app. Screenshot the result showing this policy would apply.
4. Report-only sign-in test: sign in as the test user in a private window. Then Sign-in logs > that sign-in > Conditional Access tab: policy result = Report-only: Would have applied / failure reason MFA. Screenshot.
5. Enable: set policy state = On. Screenshot. Note the time.
6. Enforced test A (MFA registered): private-window sign-in prompts for MFA and succeeds after MFA. Screenshot prompt (no codes) + success.
7. Enforced test B (if you have a user without MFA): sign-in is interrupted to register MFA or blocked per your settings. Screenshot and explain the outcome. If you cannot test B, say so in RESULTS.md.
8. Verify in sign-in logs: Conditional Access tab shows Success for the enforced sign-in. Screenshot.
9. Run `scripts/Get-CAPolicy.ps1` (read-only) and paste the policy summary into RESULTS.md.
10. Close TICKET.md including rollback instruction and the date you will turn the lab policy Off or keep it scoped to test users.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Scoped safely | Only LAB-CA-Test-Users included; break-glass excluded | ☐ Pass ☐ Fail |
| Report-only validated | What If + report-only log checked before enabling | ☐ Pass ☐ Fail |
| MFA enforced | Test sign-in prompted for MFA when policy On | ☐ Pass ☐ Fail |
| Log proves it | Sign-in log Conditional Access result = Success | ☐ Pass ☐ Fail |
| Rollback known | Policy can be set Off; recorded in ticket | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Conditional Access > LAB-CA-Require-MFA-TestUsers > Enable policy = Off. Use the excluded break-glass account if you ever lock out test users.

    ## Risk this lab teaches
    Applying MFA policy to All users without exclusions can lock out admins. Report-only + test-group scoping + break-glass exclusion is the safe rollout pattern.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Verify break-glass exclusion by policy scope and What If only; never capture break-glass credentials or use it for a demo sign-in.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('Policy.Read.All') -NoWelcome
try {
    .\scripts\Get-CAPolicy.ps1 -TenantId $LabTenantId -PolicyId $LabPolicyId
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/04-conditional-access-mfa/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/04-conditional-access-mfa/RESULTS.md)

# Results — Lab 04: Conditional Access — Require MFA

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Scoped safely | Only LAB-CA-Test-Users included; break-glass excluded | NOT RUN |
| Report-only validated | What If + report-only log checked before enabling | NOT RUN |
| MFA enforced | Test sign-in prompted for MFA when policy On | NOT RUN |
| Log proves it | Sign-in log Conditional Access result = Success | NOT RUN |
| Rollback known | Policy can be set Off; recorded in ticket | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-policy-design.png` — Policy purpose, included test users/groups, excluded break-glass account/group (name redacted), target apps, Require MFA grant control.
- [ ] `evidence/redacted/02-before-behaviour-whatif.png` — Sign-in behaviour before policy + What If expected result.
- [ ] `evidence/redacted/03-during-assignments-targets.png` — Policy assignments, target resources, conditions.
- [ ] `evidence/redacted/04-during-grant-whatif-enable.png` — Grant controls, What If result, report-only check, enablement confirmation.
- [ ] `evidence/redacted/05-after-mfa-prompt-success.png` — Fresh sign-in shows MFA prompt, successful sign-in after MFA (no codes).
- [ ] `evidence/redacted/06-after-breakglass-exclusion.png` — Break-glass exclusion verified by scope/What If — do NOT sign in as break-glass for evidence.
- [ ] `evidence/redacted/07-logs-policy-applied.png` — Sign-in log: policy applied, MFA satisfied; script output in RESULTS.md.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/04-conditional-access-mfa/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 04: Conditional Access — Require MFA

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Applying MFA policy to All users without exclusions can lock out admins. Report-only + test-group scoping + break-glass exclusion is the safe rollout pattern.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/04-conditional-access-mfa/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 04: Conditional Access — Require MFA

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Why report-only before On?
2. Why exclude a break-glass account, and how is it protected?
3. What is the difference between MFA registration and MFA enforcement?
4. Where in the sign-in log do you prove a CA policy applied?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Get-CAPolicy.ps1](../labs/04-conditional-access-mfa/scripts/Get-CAPolicy.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: Policy.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][guid]$PolicyId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('Policy.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$p = Get-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $PolicyId
if ($p.DisplayName -ne 'LAB-CA-Require-MFA-TestUsers') { throw 'Unexpected lab policy.' }
$p | Select-Object DisplayName,State,@{n='IncludesAllUsers';e={'All' -in $_.Conditions.Users.IncludeUsers}},@{n='IncludedGroupCount';e={@($_.Conditions.Users.IncludeGroups | Where-Object {$_}).Count}},@{n='GrantControls';e={$_.GrantControls.BuiltInControls -join ','}}
# Verify exact include/exclude targets and What If/sign-in results in the portal.
~~~

---

Source: [README.md](../labs/05-pim-eligible-admin/README.md)

# Lab 05 — PIM — Eligible Admin Access

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Give a test user eligible (not permanent) admin access with Privileged Identity Management, activate it with justification, and prove it expires.

**Skills shown:** PIM, just-in-time access, least privilege, activation audit

**Licence note:** PIM requires an applicable Entra ID P2 or ID Governance entitlement. If unavailable, document the design; never substitute a permanent role.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Get-PIMAssignments.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Governance proof, shown with Access Review.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

---

Source: [TICKET.md](../labs/05-pim-eligible-admin/TICKET.md)

# Ticket — Lab 05: PIM — Eligible Admin Access

    REQ-LAB-005 — Just-in-time admin. Make lab.pim01 ELIGIBLE for Helpdesk Administrator (not permanently active), 1-hour maximum activation, justification required. User activates, performs a harmless admin check, access expires/deactivates, all steps auditable.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | No permanent admin | Before: no active admin role | ☐ Pass ☐ Fail |
| Eligible assignment exists | Eligible, time-bound, low-privilege role | ☐ Pass ☐ Fail |
| Activation controlled | Justification (+ MFA if set), max 1 hour | ☐ Pass ☐ Fail |
| Active window proven | Active role shows end time | ☐ Pass ☐ Fail |
| Access ended | Deactivated/expired and back to eligible; audit log entries present | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/05-pim-eligible-admin/STEPS.md)

# Steps — Lab 05: PIM — Eligible Admin Access

    ## Before you start
    - Test user: `lab.pim01` (standard user, no permanent admin roles).
- Role choice: a low-privilege role for the lab, e.g. Helpdesk Administrator. Do NOT use Global Administrator for practice evidence.
- Activation settings decided in advance: maximum duration 1 hour, justification required, MFA on activation if your tenant allows.
- A second admin account to make the eligible assignment (you cannot approve your own lab if approval is required — set approval off for the lab or use the second account).
    - Licence: PIM needs Microsoft Entra ID P2 (or trial). If unavailable, document the design and mark 'blocked on licence' — never present a permanent role assignment as PIM.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: Users > lab.pim01 > Assigned roles shows no admin role. Screenshot.
2. Create eligible assignment: Identity governance > Privileged Identity Management > Microsoft Entra roles > Roles > Helpdesk Administrator > Add assignments > lab.pim01, Assignment type = Eligible, duration e.g. 7 days eligibility. Screenshot.
3. Set activation rules if you control them: Role settings > activation max duration 1 hour, require justification, require MFA. Screenshot.
4. Screenshot lab.pim01's view: PIM > My roles shows Eligible, not Active.
5. Activate: sign in as lab.pim01 (private window) > PIM > My roles > Activate > reason/justification 'Lab ticket REQ-LAB-005 — verify just-in-time access', duration 30–60 minutes. Screenshot activation form (no codes) and success.
6. Verify active: My roles / Assigned roles now shows Active with an end time. Screenshot. Do one harmless admin check the role allows (e.g. view a test user's properties) and note it in RESULTS.md.
7. End access: either Deactivate now, or wait for expiry if duration was short. Screenshot showing back to Eligible/not active. State which happened — do not claim expiry if you deactivated manually.
8. Verify in logs: Audit logs filter PIM / role activation for lab.pim01 shows activation (and deactivation/expiry). Screenshot.
9. Run `scripts/Get-PIMAssignments.ps1` if your tenant/licence allows; paste output or record why it could not run.
10. Close TICKET.md: eligible period, activation window, justification, evidence.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | No permanent admin | Before: no active admin role | ☐ Pass ☐ Fail |
| Eligible assignment exists | Eligible, time-bound, low-privilege role | ☐ Pass ☐ Fail |
| Activation controlled | Justification (+ MFA if set), max 1 hour | ☐ Pass ☐ Fail |
| Active window proven | Active role shows end time | ☐ Pass ☐ Fail |
| Access ended | Deactivated/expired and back to eligible; audit log entries present | ☐ Pass ☐ Fail |

    ## Rollback / reset
    PIM > Assignments > remove the eligible assignment for lab.pim01. Deactivate first if currently active.

    ## Risk this lab teaches
    Permanent admin rights are standing risk. Eligible + activation + expiry is just-in-time access. Practising with Global Administrator teaches the wrong habit.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- If privileged-access-unavailable cannot be tested safely, record that in Limits instead of attempting it.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','RoleEligibilitySchedule.Read.Directory') -NoWelcome
try {
    .\scripts\Get-PIMAssignments.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/05-pim-eligible-admin/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/05-pim-eligible-admin/RESULTS.md)

# Results — Lab 05: PIM — Eligible Admin Access

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| No permanent admin | Before: no active admin role | NOT RUN |
| Eligible assignment exists | Eligible, time-bound, low-privilege role | NOT RUN |
| Activation controlled | Justification (+ MFA if set), max 1 hour | NOT RUN |
| Active window proven | Active role shows end time | NOT RUN |
| Access ended | Deactivated/expired and back to eligible; audit log entries present | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-role-design.png` — Role chosen, why it is least privilege, eligible duration, justification/approval/MFA settings.
- [ ] `evidence/redacted/02-before-eligible-not-active.png` — Eligible assignment present, active role ABSENT, privileged access unavailable if safely testable.
- [ ] `evidence/redacted/03-during-activation-request.png` — Activation request with fictional justification, approval if configured, start/end time.
- [ ] `evidence/redacted/04-after-active-window.png` — Role active during the window, with end time visible.
- [ ] `evidence/redacted/05-after-inactive-expired.png` — Role inactive/expired after duration or deactivation — state which; never claim expiry if you deactivated.
- [ ] `evidence/redacted/06-logs-pim-audit.png` — PIM activation/audit record + expiry proof; script output or licence block recorded.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/05-pim-eligible-admin/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 05: PIM — Eligible Admin Access

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Permanent admin rights are standing risk. Eligible + activation + expiry is just-in-time access. Practising with Global Administrator teaches the wrong habit.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/05-pim-eligible-admin/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 05: PIM — Eligible Admin Access

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Eligible vs active vs permanent — what is the difference?
2. Why require justification and MFA on activation?
3. Which roles should never be permanent?
4. How do you audit who activated admin access last week?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Get-PIMAssignments.ps1](../labs/05-pim-eligible-admin/scripts/Get-PIMAssignments.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, RoleEligibilitySchedule.Read.Directory.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'RoleEligibilitySchedule.Read.Directory' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$u = Get-MgUser -UserId $UserPrincipalName -Property Id
if (-not $u.Id) { throw 'Expected fictional user not found.' }
$id = ([guid]$u.Id).ToString()
Get-MgRoleManagementDirectoryRoleEligibilityScheduleInstance -Filter "principalId eq '$id'" -All |
 Select-Object StartDateTime,EndDateTime,MemberType
# Eligibility only. Record role, active interval and expiry/deactivation separately using the portal.
~~~

---

Source: [README.md](../labs/06-access-review/README.md)

# Lab 06 — Access Review — Reviewer Decision to Removal

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Run an access review on a test group, have the reviewer deny one member, and prove the access was actually removed — not just decided.

**Skills shown:** Entra ID Governance access reviews, attestation, auto-apply results, verification

**Licence note:** Verify the applicable P2 or ID Governance entitlement for access reviews. Group-based app assignment also requires P1/P2; separate the membership and app checks.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Verify-AccessReviewGroup.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Governance proof, shown with PIM.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

---

Source: [TICKET.md](../labs/06-access-review/TICKET.md)

# Ticket — Lab 06: Access Review — Reviewer Decision to Removal

    GOV-LAB-006 — Quarterly access review (lab). Review membership of LAB-AccessReview-Test. Reviewer confirms who still needs access, denies lab.review-remove01, results auto-apply, and IAM verifies actual removal in group membership and audit logs.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Review scoped correctly | Only LAB-AccessReview-Test, named reviewer | ☐ Pass ☐ Fail |
| Decisions recorded | 2 approve + 1 deny, each with reason | ☐ Pass ☐ Fail |
| Auto-apply worked | Review applied results | ☐ Pass ☐ Fail |
| Removal actually happened | Denied user absent from group members | ☐ Pass ☐ Fail |
| Auditable | Audit log shows service removal | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/06-access-review/STEPS.md)

# Steps — Lab 06: Access Review — Reviewer Decision to Removal

    ## Before you start
    - Group: `LAB-AccessReview-Test` with 3 test members: lab.joiner01 (keep), lab.mover01 (keep), lab.leaver01 or a spare test user `lab.review-remove01` (to be denied/removed). Use a spare test user so earlier labs stay intact.
- Reviewer: a named test reviewer account (or yourself as reviewer for the lab — state that honestly; in real life the reviewer is the group/app owner).
- Decide now: one-time review, duration 1 day (or shortest your tenant allows), auto-apply results = ON so denied access is removed automatically.
    - Licence: Access reviews need Microsoft Entra ID P2 / ID Governance (or trial). If unavailable, write the design and mark 'blocked on licence' honestly.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. BEFORE evidence: Groups > LAB-AccessReview-Test > Members shows all 3 test users. Screenshot.
2. Create review: Identity governance > Access reviews > New access review. Scope = group LAB-AccessReview-Test, reviewers = chosen reviewer, duration shortest practical, Auto apply results to resource = Yes, If reviewers don't respond = take no action (lab) — record your choices in RESULTS.md. Screenshot setup.
3. Start the review and screenshot it In progress. Note start/end times; some tenants take time to provision the review.
4. Reviewer decision: sign in as reviewer (or open My Access) > Access reviews > approve lab.joiner01 + lab.mover01 with reason 'Still needs access — lab', deny lab.review-remove01 with reason 'No longer needs access — lab ticket GOV-LAB-006'. Screenshot decisions.
5. Wait for the review to complete / apply results. If your tenant allows stopping/applying early, use it and record that you did. Screenshot review status Completed/Applied.
6. THE key verification: Groups > LAB-AccessReview-Test > Members. lab.review-remove01 must be GONE; the two approved users remain. Screenshot. A deny decision without removal is a failed lab — investigate auto-apply before claiming success.
7. Verify in audit logs: removal of lab.review-remove01 from the group by the access review service. Screenshot.
8. Export/record results: review Results tab screenshot or export saved to RESULTS.md summary.
9. Run `scripts/Verify-AccessReviewGroup.ps1`; paste final membership into RESULTS.md.
10. Close TICKET.md: decisions, auto-apply result, verified removal, evidence.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Review scoped correctly | Only LAB-AccessReview-Test, named reviewer | ☐ Pass ☐ Fail |
| Decisions recorded | 2 approve + 1 deny, each with reason | ☐ Pass ☐ Fail |
| Auto-apply worked | Review applied results | ☐ Pass ☐ Fail |
| Removal actually happened | Denied user absent from group members | ☐ Pass ☐ Fail |
| Auditable | Audit log shows service removal | ☐ Pass ☐ Fail |

    ## Rollback / reset
    Re-add lab.review-remove01 to the group to reset the lab, and note the reset date in RESULTS.md.

    ## Risk this lab teaches
    Reviews that only collect decisions but never remove access give false assurance. Verification of actual membership after apply is the whole point.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Decision alone is NOT proof: the lab passes only when actual membership removal and denied app access are captured.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('GroupMember.Read.All') -NoWelcome
try {
    .\scripts\Verify-AccessReviewGroup.ps1 -TenantId $LabTenantId -GroupId $LabReviewGroupId -ExpectedApprovedUserId $ApprovedLabUserIds -ExpectedDeniedUserId $DeniedLabUserId
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/06-access-review/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/06-access-review/RESULTS.md)

# Results — Lab 06: Access Review — Reviewer Decision to Removal

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Review scoped correctly | Only LAB-AccessReview-Test, named reviewer | NOT RUN |
| Decisions recorded | 2 approve + 1 deny, each with reason | NOT RUN |
| Auto-apply worked | Review applied results | NOT RUN |
| Removal actually happened | Denied user absent from group members | NOT RUN |
| Auditable | Audit log shows service removal | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-review-design.png` — Group under review, business purpose, fictional reviewer, schedule, auto-apply setting.
- [ ] `evidence/redacted/02-before-members-access.png` — Membership including fictional user who should be denied; app access allowed if safely testable.
- [ ] `evidence/redacted/03-during-review-decisions.png` — Review started; reviewer approves correct user, denies incorrect user, both with justification; results applied.
- [ ] `evidence/redacted/04-after-actual-membership.png` — Actual membership checked: denied user ABSENT, approved user present.
- [ ] `evidence/redacted/05-after-denied-app-fails.png` — Denied user's fresh app access FAILS.
- [ ] `evidence/redacted/06-logs-review-audit.png` — Review result + audit log of removal; script output in RESULTS.md.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/06-access-review/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 06: Access Review — Reviewer Decision to Removal

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Reviews that only collect decisions but never remove access give false assurance. Verification of actual membership after apply is the whole point.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/06-access-review/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 06: Access Review — Reviewer Decision to Removal

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Who should review access — IAM, manager, or app owner? Why?
2. What happens if reviewers do not respond, and what should the default be?
3. How do you prove a denied user lost access?
4. How often should privileged groups be reviewed vs normal groups?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Verify-AccessReviewGroup.ps1](../labs/06-access-review/scripts/Verify-AccessReviewGroup.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: GroupMember.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][guid]$GroupId,
 [Parameter(Mandatory)][guid[]]$ExpectedApprovedUserId,
 [Parameter(Mandatory)][guid]$ExpectedDeniedUserId
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('GroupMember.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
$g = Get-MgGroup -GroupId $GroupId -Property Id,DisplayName,Visibility
if ($g.DisplayName -ne 'LAB-AccessReview-Test' -or $g.Visibility -eq 'HiddenMembership') { throw 'Unexpected or hidden lab group.' }
$members = @(Get-MgGroupMember -GroupId $g.Id -All)
[pscustomobject]@{ Group=$g.DisplayName; ApprovedExpected=$ExpectedApprovedUserId.Count; ApprovedPresent=@($ExpectedApprovedUserId | Where-Object { $_.ToString() -in $members.Id }).Count; DeniedPresent=($ExpectedDeniedUserId.ToString() -in $members.Id) }
~~~

---

Source: [README.md](../labs/07-signin-investigation/README.md)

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

---

Source: [TICKET.md](../labs/07-signin-investigation/TICKET.md)

# Ticket — Lab 07: Sign-in Investigation — Entra Logs

    INC-LAB-007 — User reports 'I could not sign in earlier, then it worked.' Investigate lab.signin01 sign-ins today: find the failure, identify the error code/reason, check Conditional Access and MFA result, confirm later success, and give a conclusion with next steps.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Failure found | Failed sign-in located with error code + reason | ☐ Pass ☐ Fail |
| Success confirmed | Later success with MFA + CA result Success | ☐ Pass ☐ Fail |
| Audit cross-check done | Related changes checked, present or absent recorded | ☐ Pass ☐ Fail |
| Timeline written | Times/events in order in RESULTS.md | ☐ Pass ☐ Fail |
| Conclusion evidence-based | Cause + ruled-out items + next steps stated | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/07-signin-investigation/STEPS.md)

# Steps — Lab 07: Sign-in Investigation — Entra Logs

    ## Before you start
    - Test user: `lab.signin01` (or reuse lab.joiner01) with MFA registered.
- Private/incognito window so cached sessions do not hide prompts.
- Plan exactly 3 events: (A) successful sign-in with MFA, (B) failed sign-in with a wrong password ONCE (do not trigger lockout), (C) successful sign-in again. Note UK times for each.
- Never screenshot a typed password. The failure screenshot is the error page/log, not the password field filled.
    - Licence: Sign-in logs: Free tenant keeps limited retention; P1/P2 keep longer. Work the same day you generate the events.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Generate events A, B, C as planned. Write exact times in RESULTS.md immediately.
2. Open Monitoring & health > Sign-in logs. Filter User = lab.signin01, date = today. Screenshot the list showing success + failure, redacting IP address and location detail.
3. Open the FAILED sign-in. Record: Status, Sign-in error code (e.g. 50126 = invalid username/password), Failure reason, application, Conditional Access result. Screenshot Basic info + Status.
4. Open the SUCCESSFUL sign-in after it. Record authentication requirement, MFA result, Conditional Access policies applied and result. Screenshot and the Conditional Access tab.
5. Check Audit logs for the same window: any password change, MFA method change, account disable/enable, or policy change that could explain the report? Screenshot relevant entries or record 'no related audit events'.
6. Build the timeline table in RESULTS.md: time | event | result | error code | CA/MFA | interpretation.
7. Write the conclusion in plain English: most likely cause (e.g. mistyped password, then correct password + MFA), what you ruled out (account disabled? CA block? MFA failure?), and what you would do if failures continued (check lockout/smart lockout, password reset process, risk detections if licensed).
8. Optional Graph check: run `scripts/Get-RecentSignIns.ps1` (needs AuditLog.Read.All + suitable licence) and compare with portal. Record honestly if licence/permissions blocked it.
9. Close TICKET.md with conclusion and evidence list.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Failure found | Failed sign-in located with error code + reason | ☐ Pass ☐ Fail |
| Success confirmed | Later success with MFA + CA result Success | ☐ Pass ☐ Fail |
| Audit cross-check done | Related changes checked, present or absent recorded | ☐ Pass ☐ Fail |
| Timeline written | Times/events in order in RESULTS.md | ☐ Pass ☐ Fail |
| Conclusion evidence-based | Cause + ruled-out items + next steps stated | ☐ Pass ☐ Fail |

    ## Rollback / reset
    No tenant change to roll back. If you triggered smart lockout, wait for it to clear and record it — that itself is a finding.

    ## Risk this lab teaches
    Guessing instead of reading the error code. Also: IP addresses, device IDs and correlation IDs in screenshots must be redacted before GitHub/LinkedIn.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Generate each scenario once, in order, noting the exact time — one wrong-password failure only, never trigger lockout for evidence.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('AuditLog.Read.All') -NoWelcome
try {
    .\scripts\Get-RecentSignIns.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpn -Since $LabStartUtc
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/07-signin-investigation/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/07-signin-investigation/RESULTS.md)

# Results — Lab 07: Sign-in Investigation — Entra Logs

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Failure found | Failed sign-in located with error code + reason | NOT RUN |
| Success confirmed | Later success with MFA + CA result Success | NOT RUN |
| Audit cross-check done | Related changes checked, present or absent recorded | NOT RUN |
| Timeline written | Times/events in order in RESULTS.md | NOT RUN |
| Conclusion evidence-based | Cause + ruled-out items + next steps stated | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-test-scenarios.png` — Controlled scenarios planned: success, failure, MFA required, Conditional Access grant/block, disabled leaver attempt.
- [ ] `evidence/redacted/02-before-scenario-times.png` — Scenario list with planned UK times for log correlation (in RESULTS.md).
- [ ] `evidence/redacted/03-during-signin-results.png` — Each sign-in result screen, no passwords/codes, timestamp noted per event.
- [ ] `evidence/redacted/04-after-signin-log-filtered.png` — Sign-in log filtered to fictional user/time.
- [ ] `evidence/redacted/05-logs-detail-policy-auth.png` — Log detail: result, error code, policy applied, authentication/MFA requirement; audit cross-check.
- [ ] `evidence/redacted/06-showcase-timeline.png` — Investigation timeline: event → evidence → conclusion → next action.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/07-signin-investigation/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 07: Sign-in Investigation — Entra Logs

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Guessing instead of reading the error code. Also: IP addresses, device IDs and correlation IDs in screenshots must be redacted before GitHub/LinkedIn.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/07-signin-investigation/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 07: Sign-in Investigation — Entra Logs

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. What does error 50126 mean? What about 50053 (locked) and 53003 (blocked by CA)?
2. Sign-in logs vs audit logs — what does each prove?
3. A user says MFA 'never arrived' — what do you check, in what order?
4. How long are sign-in logs kept on Free vs P1/P2, and why does it matter?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Get-RecentSignIns.ps1](../labs/07-signin-investigation/scripts/Get-RecentSignIns.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: AuditLog.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][ValidatePattern('^lab[.-][^@]+@[^@]+$')][string]$UserPrincipalName,
 [Parameter(Mandatory)][DateTimeOffset]$Since
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('AuditLog.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }
if ($Since -lt [DateTimeOffset]::UtcNow.AddDays(-2) -or $Since -gt [DateTimeOffset]::UtcNow) { throw 'Choose the UTC start of the recent lab run, within two days.' }
$upn = $UserPrincipalName.Replace("'","''")
$from = $Since.UtcDateTime.ToString('yyyy-MM-ddTHH:mm:ssZ')
Get-MgAuditLogSignIn -Filter "userPrincipalName eq '$upn' and createdDateTime ge $from" -Top 25 |
 Select-Object CreatedDateTime,@{n='ErrorCode';e={$_.Status.ErrorCode}},AppDisplayName,ConditionalAccessStatus
# Conditional Access details may be withheld without separate permissions; use the portal, not extra consent by default.
~~~

---

Source: [README.md](../labs/08-graph-powershell-automation/README.md)

# Lab 08 — Microsoft Graph PowerShell — Automation Report

**Status: Planned** — update only using the definitions in the main README
(Planned → Demo done → Repeat verified → Published). Do not mark Published
until the evidence below is captured, redacted, committed to GitHub, and the
LinkedIn post links to this folder.

**Goal:** Automate a users/groups/app-access report with Microsoft Graph PowerShell, using least-privilege read scopes, and publish the script (not raw tenant data).

**Skills shown:** Microsoft Graph PowerShell, least-privilege scopes, CSV reporting, safe scripting

**Licence note:** Basic Graph user/group reads can work on Free subject to roles and consent. Group-based app assignment requires P1/P2; report only assignments actually configured.

## Files in this lab
- `TICKET.md` — the work ticket, acceptance criteria and closure notes
- `STEPS.md` — exact step-by-step instructions
- `RESULTS.md` — fill in while you work (times, verification, conclusion)
- `SCREENSHOT-CHECKLIST.md` — every evidence image, in order
- `REPEAT-CHECKLIST.md` — second run without notes = "Repeat verified"
- `INTERVIEW-QUESTIONS.md` — questions this lab prepares you for
- `evidence/redacted/` — redacted screenshots ONLY (see repo redaction rules)
- `scripts/Get-IAMLabReport.ps1` — read-only verification/automation script

## Safety
Lab/test tenant only. Test users only. Never a real employer, university or
client tenant, and never a real person's account. Redact tenant ID, domain,
object IDs, IP addresses, real names/emails, codes and passwords from every
image before it enters this folder.

## Capture order

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Showcase: Automation proof, shown with Sign-in Investigation.

Full per-stage filenames: `SCREENSHOT-CHECKLIST.md` and `docs/05-CAPTURE-GUIDE.md` in the repo root.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.


See [the fictional report format](../labs/08-graph-powershell-automation/evidence/redacted/SAMPLE-REPORT.md). Raw CSVs are not included.

---

Source: [TICKET.md](../labs/08-graph-powershell-automation/TICKET.md)

# Ticket — Lab 08: Microsoft Graph PowerShell — Automation Report

    REQ-LAB-008 — Monthly access report (lab). Produce a repeatable report: all lab users with department/enabled status, LAB-* groups with member counts, and enterprise app assignments for LAB-* groups. Read-only, least-privilege scopes, CSV output, script saved to GitHub.

    ## Acceptance criteria
    | Check | Expected result | Result |
    |---|---|---|
    | Least privilege | Only read scopes requested; no write cmdlets | ☐ Pass ☐ Fail |
| Report produced | Users + groups + app-assignment CSVs created | ☐ Pass ☐ Fail |
| Spot-check passed | Portal counts match report for sampled items | ☐ Pass ☐ Fail |
| No raw data published | Only redacted sample in repo; full CSVs gitignored | ☐ Pass ☐ Fail |
| Session closed | Disconnect-MgGraph ran | ☐ Pass ☐ Fail |

    ## Closure notes (fill in)
    - Date/time started (UK):
    - Date/time completed (UK):
    - Tenant used (lab tenant name only, no tenant ID):
    - What was changed:
    - Verification result (Pass/Fail per criterion above):
    - Evidence files committed:
    - Problems found and how solved:
    - Status after closure: Planned / Demo done / Repeat verified / Published

---

Source: [STEPS.md](../labs/08-graph-powershell-automation/STEPS.md)

# Steps — Lab 08: Microsoft Graph PowerShell — Automation Report

    ## Before you start
    - Windows laptop with PowerShell 7 (or Windows PowerShell 5.1) and internet access.
- Install once: `Install-Module Microsoft.Graph -Scope CurrentUser` (large download; or install only needed submodules: Microsoft.Graph.Users, Microsoft.Graph.Groups, Microsoft.Graph.Applications, Microsoft.Graph.Authentication).
- Sign in with your lab admin account. Consent only to the read scopes in the script. Never put passwords, tokens or client secrets in the script or repo.
- Output folder for CSVs is local/private. Only a redacted sample (test users only, domain/IDs removed) may go to GitHub.
    - Licence: Graph PowerShell works on Free tenants for users/groups. Audit-log cmdlets need suitable licence/permissions — the script must handle that gracefully.
    - Open `RESULTS.md` and `SCREENSHOT-CHECKLIST.md` beside the portal.
    - Confirm you are in your LAB tenant (check the tenant name top-right).
      If it is a work/university tenant, STOP.

    ## Exact steps
    1. Read `scripts/Get-IAMLabReport.ps1` fully before running it. Confirm: read-only cmdlets only, scopes listed, no secrets, output path is a parameter.
2. Connect privately as described below. Do not capture the sign-in or consent screen. Record only a sanitised post-run observation.
3. Run the report for LAB-* scope. Screenshot the console summary (counts only).
4. Open the three CSVs locally: users, groups, app assignments. Check counts against the portal (spot-check 2 users, 2 groups). Record the spot-check in RESULTS.md.
5. Create the REDACTED sample for GitHub: keep only lab test users, replace domain with <redacted>, remove object IDs/IPs. Save as `evidence/redacted/sample-report-redacted.csv` and screenshot it. The full CSVs stay out of Git — .gitignore already blocks them.
6. Error-handling check: run once with a wrong output path or disconnected session and confirm the script fails clearly without partial/false data. Note the behaviour in RESULTS.md. Screenshot optional.
7. Disconnect in finally as shown below, and record the outcome without capturing account details.
8. Explain the script in README/RESULTS: each section, each scope and why it is needed, how you would schedule it safely in real life (managed identity/automation account, not a personal password).
9. Close TICKET.md with report counts, spot-check result and evidence list.

    ## Verification (all must pass)
    | Check | Expected result | Result |
    |---|---|---|
    | Least privilege | Only read scopes requested; no write cmdlets | ☐ Pass ☐ Fail |
| Report produced | Users + groups + app-assignment CSVs created | ☐ Pass ☐ Fail |
| Spot-check passed | Portal counts match report for sampled items | ☐ Pass ☐ Fail |
| No raw data published | Only redacted sample in repo; full CSVs gitignored | ☐ Pass ☐ Fail |
| Session closed | Operator confirmed Disconnect-MgGraph ran | NOT RUN |

    ## Rollback / reset
    Nothing changed in the tenant (read-only). Delete local CSVs when finished; keep only the redacted sample.

    ## Risk this lab teaches
    Publishing raw directory exports leaks names, UPNs and IDs. Hard-coding credentials in scripts is a critical failure. Both are blocked by .gitignore + redaction rules in this repo.

## Capture order (mandatory)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Capture each stage as you reach it, using the exact filenames in `SCREENSHOT-CHECKLIST.md`. Additional required checks for this lab:
- Expected columns/counts are written in Before, so the After portal check is a real test, not a glance.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.

## Read-only Graph helper

From this lab folder, set the variables below to the private, independently verified lab tenant and fictional objects selected in the portal. Check entitlement and role first. The helper does not connect automatically. Decline unexpected or broader permissions and document a block. Don't save tenant/object IDs or unredacted outputs into the repo.

~~~powershell
Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
Connect-MgGraph -TenantId $LabTenantId -ContextScope Process -Scopes @('User.Read.All','GroupMember.Read.All','Application.Read.All') -NoWelcome
try {
    .\scripts\Get-IAMLabReport.ps1 -TenantId $LabTenantId -UserPrincipalName $LabUpns -GroupId $NamedGroupIds -ServicePrincipalId $LabAppIds -RunName $UniqueRunName
} finally {
    Disconnect-MgGraph | Out-Null
}
~~~

See the helper header for checks and output boundaries. An error, missing log, partial result or unavailable app must not be treated as a negative test pass.

---

Source: [SCREENSHOT-CHECKLIST.md](../labs/08-graph-powershell-automation/SCREENSHOT-CHECKLIST.md)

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

---

Source: [RESULTS.md](../labs/08-graph-powershell-automation/RESULTS.md)

# Results — Lab 08: Microsoft Graph PowerShell — Automation Report

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Least privilege | Only read scopes requested; no write cmdlets | NOT RUN |
| Report produced | Users + groups + app-assignment CSVs created | NOT RUN |
| Spot-check passed | Portal counts match report for sampled items | NOT RUN |
| No raw data published | Only redacted sample in repo; full CSVs gitignored | NOT RUN |
| Session closed | Disconnect-MgGraph ran | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-script-design.png` — Script purpose, required Graph scopes, least-privilege reason, fictional test users/groups/apps, expected report columns.
- [ ] `evidence/redacted/02-before-manual-problem.png` — Manual problem the script solves + expected output (counts/columns) written before running.
- [ ] `evidence/redacted/03-during-powershell-run.png` — PowerShell run + output summary; tenant IDs, real emails, tokens and secrets hidden.
- [ ] `evidence/redacted/04-after-sanitised-report.png` — Sanitised fictional CSV/report sample only (full CSV stays private).
- [ ] `evidence/redacted/05-after-error-handling-portal-check.png` — Error-handling behaviour + portal sample check proving report matches membership/assignments.
- [ ] `evidence/redacted/06-logs-script-readme-sample.png` — GitHub script + README (scopes/usage/safety) + sample fictional report committed; disconnect confirmed.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):

---

Source: [REPEAT-CHECKLIST.md](../labs/08-graph-powershell-automation/REPEAT-CHECKLIST.md)

# Repeat checklist — Lab 08: Microsoft Graph PowerShell — Automation Report

"Demo done" = followed STEPS.md once. "Repeat verified" = reset the lab,
did it again WITHOUT reading the steps, and every verification passed.
Only then is this lab ready to publish as proof.

- [ ] Lab reset to the BEFORE state (see STEPS.md rollback/reset)
- [ ] Repeated from memory; noted every point where I got stuck:
- [ ] All verification checks passed again
- [ ] Fresh evidence captured and redacted
- [ ] RESULTS.md conclusion rewritten in my own words
- [ ] I can explain the risk in one sentence: Publishing raw directory exports leaks names, UPNs and IDs. Hard-coding credentials in scripts is a critical failure. Both are blocked by .gitignore + redaction rules in this repo.
- [ ] Status updated in this lab README + main README table

---

Source: [INTERVIEW-QUESTIONS.md](../labs/08-graph-powershell-automation/INTERVIEW-QUESTIONS.md)

# Interview questions — Lab 08: Microsoft Graph PowerShell — Automation Report

    Answer out loud, in your own words, pointing at your evidence. Honest
    framing: "In my Entra ID lab tenant I…" — never present lab work as
    production/employer experience.

    1. Why Graph PowerShell instead of the old AzureAD/MSOnline modules?
2. Delegated vs application permissions — when is each used?
3. How would you run this monthly without a personal account?
4. Which scopes did you request and why is each needed?

    ## 60-second story for this lab
    Ticket → risk → what I changed → how I verified (including proving the
    negative where relevant) → evidence on GitHub.

---

Source: [Get-IAMLabReport.ps1](../labs/08-graph-powershell-automation/scripts/Get-IAMLabReport.ps1)

~~~powershell
# Microsoft Graph read-only helper for a confirmed isolated Entra lab.
# Required delegated read scopes: User.Read.All, GroupMember.Read.All, Application.Read.All.
# Authenticate separately in a fresh process, using the authorized lab tenant.
[CmdletBinding()]
param(
 [Parameter(Mandatory)][guid]$TenantId,
 [Parameter(Mandatory)][string[]]$UserPrincipalName,
 [Parameter(Mandatory)][guid[]]$GroupId,
 [Parameter(Mandatory)][guid[]]$ServicePrincipalId,
 [Parameter(Mandatory)][ValidatePattern('^[A-Za-z0-9][A-Za-z0-9-]{0,35}$')][string]$RunName
)
$ErrorActionPreference = 'Stop'
$ctx = Get-MgContext
if (-not $ctx -or $ctx.TenantId -ne $TenantId.ToString() -or $ctx.ContextScope -ne 'Process' -or $ctx.AuthType -ne 'Delegated') {
 throw 'Use a process-scoped delegated connection to the independently confirmed lab tenant.'
}
$missing = @('User.Read.All', 'GroupMember.Read.All', 'Application.Read.All' | Where-Object { $_ -notin $ctx.Scopes })
if ($missing.Count) { throw ('Missing approved read scopes: ' + ($missing -join ', ')) }

if (@($UserPrincipalName | Where-Object { $_ -notmatch '^lab[.-][^@]+@[^@]+$' }).Count) { throw 'Only fictional lab UPNs are permitted.' }
$users = @(foreach ($upn in $UserPrincipalName) {
 $u = Get-MgUser -UserId $upn -Property Id,DisplayName,Department,JobTitle,AccountEnabled
 if (-not $u.Id) { throw 'A requested fictional user could not be resolved.' }
 $u | Select-Object DisplayName,Department,JobTitle,AccountEnabled
})
$groupsById = @{}
$groups = @(foreach ($id in $GroupId) {
 $g = Get-MgGroup -GroupId $id -Property Id,DisplayName,Visibility
 if (-not $g.Id -or $g.DisplayName -notlike 'LAB-*' -or $g.Visibility -eq 'HiddenMembership') { throw 'Refusing missing, non-lab or hidden-membership group.' }
 $groupsById[$g.Id] = $g.DisplayName
 [pscustomobject]@{Group=$g.DisplayName;DirectMemberCount=@(Get-MgGroupMember -GroupId $g.Id -All).Count}
})
$apps = @(foreach ($id in $ServicePrincipalId) {
 $app = Get-MgServicePrincipal -ServicePrincipalId $id -Property Id,DisplayName
 if (-not $app.Id -or $app.DisplayName -notlike 'LAB-*') { throw 'Refusing missing or non-lab enterprise app.' }
 foreach ($assignment in @(Get-MgServicePrincipalAppRoleAssignedTo -ServicePrincipalId $app.Id -All)) {
  if ($assignment.PrincipalType -eq 'Group' -and $assignment.PrincipalId -and $groupsById.ContainsKey($assignment.PrincipalId.ToString())) {
   [pscustomobject]@{App=$app.DisplayName;AssignedGroup=$groupsById[$assignment.PrincipalId.ToString()]}
  }
 }
})
# No directory-wide enumeration; any failed read stops the report before export.
$private = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Zee-IAM-Work/Evidence-Private'
if (-not (Test-Path -LiteralPath $private -PathType Container) -or ((Get-Item -LiteralPath $private).Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Create and verify the local private evidence folder first.' }
$out = Join-Path $private ("Graph-" + $RunName)
if (Test-Path -LiteralPath $out) { throw 'Choose a new run name; existing evidence will not be overwritten.' }
[void](New-Item -ItemType Directory -Path $out)
$users | Export-Csv -LiteralPath (Join-Path $out 'users.csv') -NoTypeInformation
$groups | Export-Csv -LiteralPath (Join-Path $out 'groups.csv') -NoTypeInformation
$appFile = Join-Path $out 'app-assignments.csv'
if ($apps.Count) { $apps | Export-Csv -LiteralPath $appFile -NoTypeInformation }
else { '"App","AssignedGroup"' | Set-Content -LiteralPath $appFile }
[pscustomobject]@{Users=$users.Count;Groups=$groups.Count;RequestedApps=$ServicePrincipalId.Count;MatchingAssignments=$apps.Count}
# This report is not evidence of effective sign-in access. Run Disconnect-MgGraph in a finally block.
~~~
