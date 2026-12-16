# Microsoft Entra ID — IAM Lab Portfolio

Hands-on Identity and Access Management labs in a Microsoft Entra ID **lab
tenant**: joiner/mover/leaver lifecycle, Conditional Access, Privileged
Identity Management, access reviews, sign-in investigation and Microsoft
Graph PowerShell automation.

> Honest Scope: this is lab evidence, built to practise and prove IAM
> Analyst / Identity Operations skills. It is not production or employer
> experience, and each lab says exactly what was and was not tested
> (including licence limits).

## Lab status
| # | Lab | Status | Date verified | LinkedIn post |
|---|---|---|---|---|
| 01 | [Mover — Department Transfer](labs/01-mover-department-transfer/README.md) | Planned | — | — |
| 02 | [Leaver — Offboarding](labs/02-leaver-offboarding/README.md) | Planned | — | — |
| 03 | [Joiner — Onboarding](labs/03-joiner-onboarding/README.md) | Planned | — | — |
| 04 | [Conditional Access — Require MFA](labs/04-conditional-access-mfa/README.md) | Planned | — | — |
| 05 | [PIM — Eligible Admin Access](labs/05-pim-eligible-admin/README.md) | Planned | — | — |
| 06 | [Access Review — Reviewer Decision to Removal](labs/06-access-review/README.md) | Planned | — | — |
| 07 | [Sign-in Investigation — Entra Logs](labs/07-signin-investigation/README.md) | Planned | — | — |
| 08 | [Microsoft Graph PowerShell — Automation Report](labs/08-graph-powershell-automation/README.md) | Planned | — | — |

## Status definitions (no lab skips a stage)
- **Planned** — instructions written, not yet run.
- **Demo done** — run once following the steps, evidence captured.
- **Repeat verified** — reset and repeated without notes; every
  verification check passed again. This is the publish gate.
- **Published** — redacted evidence committed here AND LinkedIn post live
  linking to the lab folder.

## How each lab is structured
Every lab folder contains the ticket, exact steps, a results template,
screenshot checklist, repeat checklist, interview questions, read-only
scripts and a `evidence/redacted/` folder. Verification always includes
proving the negative where it matters (old access gone, sign-in blocked,
denied user actually removed).

## Safety and redaction
Lab tenant and test users only. No passwords, MFA codes, tenant/object IDs,
IP addresses, real names or raw directory exports are published. Full rules:
[docs/01-EVIDENCE-AND-REDACTION-RULES.md](docs/01-EVIDENCE-AND-REDACTION-RULES.md).

## Start here
1. [Master instructions](docs/00-MASTER-INSTRUCTIONS.md)
2. [Tenant setup and safety](docs/04-TENANT-SETUP-AND-SAFETY.md)
3. Recommended run order: 03 Joiner → 01 Mover → 02 Leaver → 04 Conditional
   Access → 05 PIM → 06 Access Review → 07 Sign-in Investigation →
   08 Graph PowerShell. (Folder numbers keep the original list order.)

## Capture order (every lab)

Creating/setup → Before → During change → After → Logs/verification → Limits/lesson

Full guide: [docs/05-CAPTURE-GUIDE.md](docs/05-CAPTURE-GUIDE.md). Showcase: Mover = flagship Featured proof; Joiner+Mover+Leaver = JML case; PIM + Access Review = governance; Sign-in Investigation + Graph PowerShell = operations/automation.

Never capture for publishing: passwords, MFA codes, QR/recovery codes, client secrets, tokens, tenant/object IDs, real emails, phone numbers or break-glass credentials. Raw evidence stays private; only redacted evidence goes to LinkedIn/GitHub.


## Licence and publication boundaries

See [the tenant and feature checks](docs/04-TENANT-SETUP-AND-SAFETY.md). This scaffold contains no completed evidence. The owner independently repeats and documents every lab before any evidence release; LinkedIn requires separate approval.
