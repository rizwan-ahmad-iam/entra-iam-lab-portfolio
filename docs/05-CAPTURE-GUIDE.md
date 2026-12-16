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
