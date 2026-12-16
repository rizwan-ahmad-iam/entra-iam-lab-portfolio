# Evidence index

Nine selected native screenshots are published in this repository. All show fictional lab accounts and groups. Object IDs and request/correlation IDs are masked with opaque blocks. The lifecycle diagram is an illustration, not evidence.

| File | Scenario | What it proves | Class |
|---|---|---|---|
| `evidence/selected/01-joiner-exactly-two-finance-groups.png` | Joiner | Exactly two approved Finance groups | Native screenshot |
| `evidence/selected/02-joiner-audit.png` | Joiner | Account creation and both group grants audited as successful | Native screenshot |
| `evidence/selected/03-mover-before-sales-crm.png` | Mover | Before state: Sales and CRM groups | Native screenshot |
| `evidence/selected/04-mover-zero-memberships.png` | Mover | Zero-membership checkpoint after removals | Native screenshot |
| `evidence/selected/05-mover-after-finance.png` | Mover | After state: only Finance groups | Native screenshot |
| `evidence/selected/06-mover-audit-order.png` | Mover | Audit order: removals before grants | Native screenshot |
| `evidence/selected/07-leaver-zero-groups.png` | Leaver | Zero group memberships after offboarding | Native screenshot |
| `evidence/selected/08-leaver-signin-50057.png` | Leaver | Fresh sign-in denied, error 50057, account disabled | Native screenshot |
| `evidence/selected/09-signin-50126.png` | Sign-in investigation | Wrong-password failure, error 50126 | Native screenshot |
| `docs/illustrations/01-lifecycle-diagram.png` | Overview | Lifecycle explainer | Illustration — not evidence |

## Not included, and why
- The full stage-by-stage capture set: this repository publishes the decisive frames only, so a reviewer can trace each claim without opening dozens of near-duplicate screenshots.
- A native Microsoft Graph terminal screenshot: the live read-only Graph check is documented as a text record in the main README and is not presented as visual proof.
- Conditional Access, PIM and access-review screenshots: those controls were designed, not implemented, on Entra ID Free.
