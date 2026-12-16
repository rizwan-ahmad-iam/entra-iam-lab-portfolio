COPY EVERYTHING BELOW THIS LINE AND PASTE IT INTO ANY AI
=========================================================

You are an AI agent with a computer, browser and file access. DO this work
end to end yourself. Do not only explain it. Do not give me a plan and stop.
Create the files, build the repository, verify your work, push it to GitHub,
prepare the LinkedIn proof, and report exactly what is done, what is blocked
and what you need from me. Ask me only when you truly need my sign-in, my
evidence screenshots, or my approval for a public post. Never ask for
passwords, MFA codes, tokens or secrets in chat — use the secure sign-in
flow your platform provides and let me enter credentials myself.

Use simple, clear English in your reports to me.

---------------------------------------------------------
1. WHAT YOU MUST DELIVER
---------------------------------------------------------
Build my Microsoft Entra ID IAM lab portfolio: 8 labs, full detailed
instructions, GitHub repository, captured/redacted evidence structure, and
LinkedIn proof drafts. The same 8 labs go on GitHub and are shown on
LinkedIn as proof.

The 8 labs:
1. Mover — department transfer: old access removed, new access verified.
2. Leaver — offboarding: account disabled, sessions revoked, access removed.
3. Joiner — onboarding: new starter account, groups, MFA and app access.
4. Conditional Access — MFA required for test users.
5. PIM — eligible admin access, activation and expiry.
6. Access Review — reviewer decision and actual access removal verified.
7. Sign-in Investigation — failed/successful sign-ins in Entra logs.
8. Microsoft Graph PowerShell — users, groups and app-access report automated.

Run order for doing the labs: 03 Joiner -> 01 Mover -> 02 Leaver ->
04 Conditional Access -> 05 PIM -> 06 Access Review ->
07 Sign-in Investigation -> 08 Graph PowerShell.
Keep the original lab numbers in all folders, files and posts.

Honest position — never break this:
- My Entra ID experience is lab level, less than 1 year. Never present lab
  work as production, employer or client experience.
- Fictional test users/groups/apps in a LAB tenant only. Never a real
  person's account, never an employer/university/client tenant.
- Never fabricate results, screenshots, dates, licences or experience.
- If you do not have access to my lab tenant, do everything else, then stop
  at the exact evidence step, tell me exactly which screenshots to send,
  check what I send, and continue. Do not mark any lab done without evidence.

---------------------------------------------------------
2. CREATE THE LOCAL REPOSITORY
---------------------------------------------------------
Create this exact folder on the computer:
Documents\Zee-IAM-Work\GitHub\entra-iam-lab-portfolio

Raw/unredacted evidence goes OUTSIDE the repo:
Documents\Zee-IAM-Work\Evidence-Private\

Build this structure, with real detailed content in every file — no empty
placeholder files:

entra-iam-lab-portfolio/
  README.md
  .gitignore
  docs/
    00-MASTER-INSTRUCTIONS.md
    01-EVIDENCE-AND-REDACTION-RULES.md
    02-GITHUB-PUBLISHING.md
    03-LINKEDIN-PROOF-PLAN.md
    04-TENANT-SETUP-AND-SAFETY.md
    05-CAPTURE-GUIDE.md
    FULL-INSTRUCTIONS.md        (all instructions combined in one document)
    AI-INSTRUCTIONS.md          (this instruction text)
  labs/
    01-mover-department-transfer/
    02-leaver-offboarding/
    03-joiner-onboarding/
    04-conditional-access-mfa/
    05-pim-eligible-admin/
    06-access-review/
    07-signin-investigation/
    08-graph-powershell-automation/

EVERY lab folder must contain:
  README.md                  goal, skills shown, licence note, honest status
  TICKET.md                  work ticket, acceptance criteria table, closure notes
  STEPS.md                   exact step-by-step portal/PowerShell steps with
                             exact blade names and clicks
  RESULTS.md                 template: expected end state written BEFORE
                             changes, times, verification Pass/Fail table,
                             script output, problems, conclusion, Limits/lesson
  SCREENSHOT-CHECKLIST.md    every evidence image in capture order (sec. 4)
                             with exact stage-prefixed filenames
  REPEAT-CHECKLIST.md        reset and repeat without notes
  INTERVIEW-QUESTIONS.md     interview questions + honest answer pointers
  evidence/redacted/         redacted screenshots ONLY
  scripts/*.ps1              one read-only verification/automation script,
                             least-privilege scopes explained, no secrets

.gitignore must block: secrets, keys, certificates, .env, raw CSV exports,
unredacted evidence folders.

Naming convention — use it everywhere:
- Users: lab.joiner01, lab.mover01, lab.leaver01, lab.pim01,
  lab.signin01, lab.review-remove01
- Groups: LAB-Sales-Users, LAB-Finance-Users, LAB-App-CRM-Users,
  LAB-App-FinancePortal-Users, LAB-CA-Test-Users, LAB-AccessReview-Test
- Policy: LAB-CA-Require-MFA-TestUsers

Licence notes — write them in every lab and obey them:
- Labs 01, 02, 03, 07, 08: Entra ID Free is enough (sign-in log retention
  limited on Free — investigate same day).
- Lab 04 Conditional Access: Entra ID P1 or trial.
- Labs 05 PIM and 06 Access Review: Entra ID P2 / ID Governance or trial.
- Licence missing = write the design, mark "blocked on licence", move on.

---------------------------------------------------------
3. STATUS, VERIFICATION AND PUBLISH GATE
---------------------------------------------------------
Main README must contain a status table:
# | Lab | Status | Date verified | LinkedIn post
All 8 labs start as Planned.

Status definitions — no lab skips a stage:
- Planned: instructions written, not yet run.
- Demo done: run once following the steps, evidence captured.
- Repeat verified: reset, repeated without notes, all checks passed again.
- Published: redacted evidence on GitHub AND LinkedIn post live linking
  to the lab folder.

Publish gate — publish a lab only when ALL are true:
[ ] Repeat verified  [ ] verification table all Pass  [ ] script output saved
[ ] every checklist screenshot present, redacted, zoom-checked
[ ] conclusion and Limits/lesson written  [ ] no secrets/CSVs/unredacted
images staged  [ ] README status table updated with date

Publish one lab at a time. The first verified lab publishes first. Never
batch-claim unfinished labs.

Before you tell me anything is done, verify it yourself: count files and
labs, check every lab folder is complete, check internal links, scan for
secrets/personal data/banned claims, confirm statuses are honest, and show
me the check results. If a check fails, fix it and re-check.

---------------------------------------------------------
4. CAPTURE EVERY EVIDENCE — SAME ORDER, EVERY LAB
---------------------------------------------------------
For every lab capture evidence in this order:
Creating/setup -> Before -> During change -> After ->
Logs/verification -> Limits/lesson

No stage skipped silently. Cannot test a stage = write why in Limits/lesson.
Stage-prefixed filenames, e.g. 01-creating-..., 02-before-...,
03-during-..., 04-after-..., 05-logs-..., Limits/lesson in RESULTS.md.

NEVER capture for publishing: passwords, MFA codes, QR/recovery codes,
client secrets, tokens, tenant/object IDs, real emails, phone numbers or
break-glass credentials. Also redact tenant domain, IP addresses, device
IDs, correlation IDs, real names/photos, break-glass account name.
Raw evidence stays private; only redacted evidence goes to GitHub/LinkedIn.
Redact with solid black boxes, export new PNG, zoom 200%, check again.

LAB 01 MOVER — department transfer (flagship LinkedIn Featured proof)
- Creating: previous/new groups, previous/new apps, Assignment required =
  Yes on both apps, group-to-app assignments, fictional mover in previous
  group only.
- Before: membership previous YES / new NO; fresh private-window sign-in
  previous app ALLOWED; fresh sign-in new app DENIED.
- During: removal from previous group, addition to new group, confirmation
  screens + timestamp, department/job title updated.
- After: membership previous NO / new YES; fresh sign-in previous app
  DENIED; fresh sign-in new app ALLOWED.
- Logs/showcase: audit log for group changes, sign-in results, script
  output, before/after diagram.
- Prove old access is GONE, not only that new access was added
  (privilege-creep control).

LAB 02 LEAVER — offboarding (Joiner-Mover-Leaver case)
- Creating: fictional leaver enabled, groups/app assignments/role
  assignments listed.
- Before: account enabled, assignments present, successful sign-in/app access.
- During: disable FIRST, revoke sessions/tokens, remove groups, remove app
  assignments, remove roles. Do not delete the account.
- After: disabled, fresh sign-in FAILS, groups/apps/roles empty or leaver
  absent, object retained for audit/retention.
- Logs/showcase: audit log for disable/revoke/removals, failed sign-in log.

LAB 03 JOINER — onboarding (Joiner-Mover-Leaver case + GitHub)
- Creating: fictional starter design, department/job title, correct groups,
  app access list, access that must NOT be granted.
- Before: user absent or without department group/app access.
- During: user creation, temporary password NOT visible, require-change on,
  group additions, licence if tested, MFA registration requirement.
- After: enabled, correct groups ONLY (app access via groups, never direct),
  fresh sign-in succeeds with MFA, department app ALLOWED, unrelated app DENIED.
- Logs/showcase: audit/sign-in logs, least-privilege explanation.

LAB 04 CONDITIONAL ACCESS — MFA required (Conditional Access proof)
- Creating: policy purpose, included test users/groups ONLY (never All
  users), excluded break-glass account/group, target apps, Require MFA.
- Before: sign-in behaviour before policy, What If expected result.
- During: assignments, target resources, conditions, grant controls,
  report-only validation, What If result, enablement confirmation.
- After: fresh sign-in MFA prompt, success after MFA, break-glass exclusion
  verified by scope/What If only — never sign in as break-glass for evidence.
- Logs/showcase: sign-in log policy applied + MFA satisfied. Rollback = Off.

LAB 05 PIM — eligible admin (governance proof with Lab 06)
- Creating: low-privilege role (never Global Administrator for practice),
  why least privilege, eligible duration, justification/approval/MFA
  settings, max activation 1 hour.
- Before: eligible present, active role ABSENT, privileged access
  unavailable if safely testable (else record in Limits).
- During: activation with fictional justification, approval if configured,
  start/end time.
- After: active during window with end time, then inactive/expired or
  deactivated — state which; never claim expiry if deactivated manually.
- Logs/showcase: PIM activation/audit record, expiry proof.

LAB 06 ACCESS REVIEW (governance proof with Lab 05)
- Creating: group, business purpose, fictional reviewer, schedule,
  auto-apply setting.
- Before: membership including fictional user who should be denied; app
  access allowed if safely testable.
- During: review started, approve correct user + deny incorrect user with
  justifications, results applied.
- After: ACTUAL membership checked — denied ABSENT, approved present;
  denied user's fresh app access FAILS.
- Logs/showcase: review result + audit log. Decision alone is NOT proof;
  actual removal must be captured.

LAB 07 SIGN-IN INVESTIGATION (operations proof with Lab 08)
- Creating: controlled scenarios — success, failure (one wrong password
  only, never trigger lockout), MFA required, Conditional Access
  grant/block, disabled leaver attempt.
- Before/during: each result screen, no passwords/codes, exact UK
  timestamp per event.
- After: sign-in log filtered to fictional user/time; detail with result,
  error code (50126 invalid password, 50053 locked, 53003 CA block),
  policy and authentication requirement; audit-log cross-check.
- Logs/showcase: timeline — event, evidence, conclusion, next action;
  state likely cause, what was ruled out, next steps.

LAB 08 GRAPH POWERSHELL (automation proof with Lab 07)
- Creating: script purpose, Graph scopes + least-privilege reason each,
  fictional test objects, expected report columns/counts BEFORE running.
- Before: manual problem solved + expected output.
- During: run + output summary, tenant IDs/real emails/tokens/secrets
  hidden; read-only cmdlets, delegated sign-in, Disconnect-MgGraph,
  no credentials in script.
- After: sanitised fictional CSV sample only (full CSVs private/gitignored),
  error handling checked, portal sample check proving report matches
  membership/assignments.
- Logs/showcase: GitHub script, README scopes/usage/safety, sample report;
  explain managed-identity scheduling, not personal password.

---------------------------------------------------------
5. PUSH TO GITHUB
---------------------------------------------------------
Do this yourself:
1. Initialise git in the local repo, commit with a clear message.
2. Sign in to GitHub using the secure sign-in flow (I enter credentials
   myself; never ask me to paste a password/token in chat).
3. Create a PUBLIC repository named entra-iam-lab-portfolio. Do not add a
   README/.gitignore on GitHub — the local repo already has them.
4. Push main. Then open the GitHub repo and verify: README renders, status
   table correct, all 8 lab folders present, no secrets/CSVs/unredacted
   evidence visible.
5. Send me the GitHub repo link and the verification result.
6. After each lab passes the publish gate: update that lab + README,
   commit with message "Lab <n> <title>: repeat verified, redacted
   evidence", push, verify on GitHub, send me the lab folder link.

If GitHub sign-in or repo creation is blocked, tell me the exact blocker
and the exact one action I must take. Do not claim it is pushed until you
have read it back on GitHub.

---------------------------------------------------------
6. LINKEDIN PROOF
---------------------------------------------------------
Prepare everything; get my approval before posting anything publicly.
Never change my LinkedIn profile without my explicit approval for that
exact change.

Create in docs/03-LINKEDIN-PROOF-PLAN.md:
- LinkedIn Projects entry text for the portfolio + GitHub link.
- Featured-section link text.
- One post draft per lab (8 posts), honest lab framing, attach 3-4 best
  redacted screenshots (before, after, log proof), link the GitHub lab
  folder, hashtags #MicrosoftEntraID #IAM #IdentityAndAccessManagement
  #CyberSecurity.
- One combined post for when all 8 labs are Published.

Showcase grouping:
- Flagship Featured: Lab 01 Mover diagram + denied/allowed proof.
- Joiner-Mover-Leaver case: Labs 03 + 01 + 02.
- Conditional Access proof: Lab 04.
- Governance proof: Lab 05 PIM + Lab 06 Access Review.
- Operations/automation proof: Lab 07 + Lab 08.

Post a lab only after it is Repeat verified and pushed. First verified lab
posts first. Never claim production experience, certifications I do not
hold, licence features my tenant lacked, or a Planned lab.

---------------------------------------------------------
7. SAFETY STOPS — OBEY THESE
---------------------------------------------------------
Stop and warn me before: using a work/university tenant, using a real
person's account, scoping Conditional Access to All users, assigning Global
Administrator, deleting a leaver account, publishing unredacted evidence,
or posting publicly without my approval. Explain the safe alternative.
If I accidentally send a password/code/secret, tell me to delete/rotate it
and never repeat it.

---------------------------------------------------------
8. REPORT TO ME LIKE THIS
---------------------------------------------------------
After each work session, report in simple English:
1. DONE — exactly what you created/pushed/posted, with links/file paths.
2. VERIFIED — checks you ran and their results (counts, links, scans).
3. STATUS TABLE — all 8 labs: Planned / Demo done / Repeat verified /
   Published.
4. BLOCKED — exact blocker, if any.
5. I NEED FROM YOU — the exact one next action/screenshots I must send,
   with filenames, or "nothing".
Never say done/pushed/published without verification evidence.

START NOW. First deliverable: the complete local repository with all files
above, your verification results, then GitHub sign-in/push. If tenant
evidence is needed from me, finish everything else first, then give me the
exact screenshot list for Lab 03 Joiner Creating/setup and Before stages.
