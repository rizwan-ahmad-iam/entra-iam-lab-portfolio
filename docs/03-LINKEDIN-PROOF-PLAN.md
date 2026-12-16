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
