# Microsoft Entra ID / IAM Portfolio
By Rizwan Ahmad — IAM | Microsoft Entra ID | Cloud Security Engineering

Practical Microsoft Entra ID and identity access management cases. Each completed case shows the ticket, before state, change, after state, log verification, limits and lesson. Evidence is native redacted screenshots and safe scripts; diagrams are labelled illustrations, not evidence.

## Sections
1. Identity lifecycle
2. Authentication and Conditional Access
3. Privileged Identity Management
4. Access reviews and governance
5. Guest access, SSO and RBAC
6. Sign-in investigation
7. Graph and PowerShell automation

Completed sections link to evidence. Current-work sections state the honest boundary and do not claim implementation before proof exists.

## Current evidence
- Identity lifecycle: joiner exactly two approved Finance groups; mover old access removed to zero before Finance grants; leaver disabled, sessions revoked, groups removed and fresh sign-in denied with error 50057.
- Sign-in investigation: wrong-password error 50126 separated from successful sign-in.
- Verification: Entra audit/sign-in logs and read-only Microsoft Graph checks.
- Current work: PIM, Conditional Access and access reviews, with implementation evidence to follow.

### Labs
- [01 Joiner onboarding — Implemented](labs/01-joiner-onboarding/README.md)
- [02 Mover department transfer — Implemented](labs/02-mover-department-transfer/README.md)
- [03 Leaver offboarding — Implemented](labs/03-leaver-offboarding/README.md)
- [04 Sign-in investigation — Implemented](labs/04-sign-in-investigation/README.md)
- [05 Premium controls — Designed, not yet implemented](labs/05-premium-controls-designed/README.md)

### Evidence index and supporting docs
- [Evidence index](docs/evidence-index.md)
- [Implemented vs designed scorecard](docs/implemented-designed-scorecard.md)
- [Architecture and access model](docs/architecture-and-access-model.md)
- [Operator lessons](docs/operator-lessons.md)
- [Lifecycle diagram — labelled illustration, not evidence](docs/illustrations/01-lifecycle-diagram.png)

### Selected native evidence screenshots
- [01 Joiner — exactly two Finance groups](evidence/selected/01-joiner-exactly-two-finance-groups.png)
- [02 Joiner — audit log](evidence/selected/02-joiner-audit.png)
- [03 Mover — before, Sales and CRM access](evidence/selected/03-mover-before-sales-crm.png)
- [04 Mover — zero-membership checkpoint](evidence/selected/04-mover-zero-memberships.png)
- [05 Mover — after, Finance access](evidence/selected/05-mover-after-finance.png)
- [06 Mover — audit order](evidence/selected/06-mover-audit-order.png)
- [07 Leaver — zero groups](evidence/selected/07-leaver-zero-groups.png)
- [08 Leaver — sign-in denied, error 50057](evidence/selected/08-leaver-signin-50057.png)
- [09 Sign-in investigation — error 50126](evidence/selected/09-signin-50126.png)

### Script
- [Test-EntraLifecycleCheckpoint.ps1 — read-only lifecycle verification script](scripts/Test-EntraLifecycleCheckpoint.ps1)
