# Microsoft Entra ID Identity Lifecycle Lab

### Joiner, mover, leaver and sign-in investigation — proved in logs, not just claimed

**Rizwan Ahmad** · IAM | Microsoft Entra ID | Cloud Security Engineering  
[GitHub](https://github.com/rizwan-ahmad-iam) · [LinkedIn](https://www.linkedin.com/in/rizwan-ahmad-iam/) · United Kingdom

Background: user-access and IT support at Torcia Education System, including staff/student access support for examination and attendance systems.

> A fictional-user identity lifecycle case study in an isolated Microsoft Entra ID Free lab. Every implemented result below is backed by native portal, audit-log or sign-in-log screenshots, with the limits stated beside the claim.

**Target roles:** IAM Analyst · Identity Operations Analyst · Access Management Analyst · identity-bearing IT Support / Service Desk  
**Demonstrated:** joiner–mover–leaver operations · group-based access · least-privilege checks · audit and sign-in log verification · negative testing · read-only Microsoft Graph PowerShell · evidence redaction

---

## Results at a glance

| Scenario | Demonstrated result | Decisive evidence |
|---|---|---|
| **[Joiner](labs/01-joiner-onboarding/README.md)** | Enabled account with **exactly two approved Finance groups**; creation and both grants audited | [Groups](evidence/selected/01-joiner-exactly-two-finance-groups.png) · [Audit log](evidence/selected/02-joiner-audit.png) |
| **[Mover](labs/02-mover-department-transfer/README.md)** | Sales/CRM access **removed to zero memberships before** Finance groups were granted; audit order verified | [Before](evidence/selected/03-mover-before-sales-crm.png) · [Zero checkpoint](evidence/selected/04-mover-zero-memberships.png) · [After](evidence/selected/05-mover-after-finance.png) · [Audit order](evidence/selected/06-mover-audit-order.png) |
| **[Leaver](labs/03-leaver-offboarding/README.md)** | Account disabled, sessions revoked, groups reduced to zero; fresh sign-in **denied, error 50057** | [Zero groups](evidence/selected/07-leaver-zero-groups.png) · [50057 denial](evidence/selected/08-leaver-signin-50057.png) |
| **[Sign-in investigation](labs/04-sign-in-investigation/README.md)** | Wrong-password **error 50126** distinguished from a successful sign-in seconds later | [50126 detail](evidence/selected/09-signin-50126.png) |
| **[Premium controls](labs/05-premium-controls-designed/README.md)** | Conditional Access, PIM and access reviews **designed, not implemented** — Entra ID Free licence boundary | Design summary only; no enforcement claimed |

**Review in two minutes:** results table → mover zero-membership checkpoint and audit order → leaver 50057 denial → [Implemented / Designed / Blocked scorecard](docs/implemented-designed-scorecard.md).

---

## The operational problem

Identity lifecycle failures are access failures:

- a **joiner** granted broader access than approved;
- a **mover** who keeps the previous department's entitlements;
- a **leaver** whose account, memberships or sessions survive departure;
- a **sign-in failure** misdiagnosed because nobody read the error code.

Each scenario here defines the approved outcome first, makes the change in the safest order, then proves the result in logs — not only in the final portal view.

![Lifecycle diagram — illustration, not evidence](docs/illustrations/01-lifecycle-diagram.png)
*Explanatory diagram only. The native screenshots below are the evidence.*

## Selected native evidence

Nine decisive frames are published. The full claim-by-claim mapping is in the [evidence index](docs/evidence-index.md); redaction rules are in [evidence and redaction](docs/evidence-and-redaction.md).

### Joiner — exactly the approved access

![Joiner with exactly two approved Finance groups](evidence/selected/01-joiner-exactly-two-finance-groups.png)
**Proves:** the account holds exactly the two approved Finance groups. **Does not prove:** first sign-in, MFA enrolment or application access. *Native redacted screenshot; object IDs masked.*

![Joiner creation and group grants in audit log](evidence/selected/02-joiner-audit.png)
**Proves:** account creation and both group grants were recorded as successful audit events.

### Mover — remove before grant

![Mover before: Sales and CRM groups](evidence/selected/03-mover-before-sales-crm.png)
**Before:** `LAB-App-CRM-Users` and `LAB-Sales-Users`.

![Mover checkpoint: old memberships removed to zero](evidence/selected/04-mover-zero-memberships.png)
**Checkpoint:** “Not a member of any groups” — old access fully removed before any Finance grant, so old and new entitlements never overlapped.

![Mover after: only Finance groups](evidence/selected/05-mover-after-finance.png)
**After:** only the two Finance groups remain.

![Mover audit ordering: removals before grants](evidence/selected/06-mover-audit-order.png)
**Proves:** both removals precede both Finance grants in the audit log. **Does not prove:** application authorisation changed — group membership alone is not app access.

### Leaver — disable, revoke, remove, then test

![Leaver after: zero groups](evidence/selected/07-leaver-zero-groups.png)
**After:** “Not a member of any groups.”

![Leaver fresh sign-in denied, error 50057](evidence/selected/08-leaver-signin-50057.png)
**Negative test:** fresh sign-in failed with error **50057**, “The user account is disabled.” **Does not prove:** every previously issued token expired in every application. *Request and correlation IDs masked.*

### Sign-in investigation — read the code first

![Sign-in investigation: wrong-password error 50126](evidence/selected/09-signin-50126.png)
**Proves:** error **50126** (invalid username or password) was identified as a credential failure, distinct from the leaver's 50057 account-disabled failure, and followed by a successful sign-in. **Does not prove:** MFA, Conditional Access or self-service password reset. *Request and correlation IDs masked.*

## Decisions that matter

- **Remove before grant.** The mover's zero-membership checkpoint was captured between removal and grant, so the safe order is provable afterwards.
- **Negative tests close the loop.** Offboarding was not declared complete at “sessions revoked”; a fresh sign-in was attempted and denied (50057).
- **Logs over final state.** Portal views were corroborated against audit-log ordering and sign-in-log error codes.
- **Independent read-only check.** Live Microsoft Graph queries on 16 December 2026 confirmed the joiner enabled with two Finance groups, the mover enabled with two Finance groups and no Sales/CRM groups, and the leaver disabled with zero direct groups, then disconnected. No native Graph terminal screenshot is published, so this is documented as a text record, not visual proof.
- **Honest licence boundary.** Premium controls are labelled designed rather than dressed up as implemented on a free tenant.

More in [operator lessons](docs/operator-lessons.md) and the [architecture and access model](docs/architecture-and-access-model.md).

## Implemented / Designed / Blocked

| Status | Scope |
|---|---|
| **Implemented** (Entra ID Free lab) | Joiner, mover, leaver, sign-in investigation, read-only Graph verification |
| **Designed — blocked by licence** | Conditional Access, PIM, access reviews |
| **Not claimed** | MFA enforcement, application access, Azure CLI live output, joiner first sign-in |

Detail: [implemented / designed scorecard](docs/implemented-designed-scorecard.md).

## Repeatable verification script

[`scripts/Test-EntraLifecycleCheckpoint.ps1`](scripts/Test-EntraLifecycleCheckpoint.ps1) is a read-only Microsoft Graph check of one fictional account's enabled state and direct group memberships against an expected checkpoint. Tenant, domain and group IDs are parameters — no tenant identifiers are stored in this repository. Delegated scopes are limited to `User.Read.All` and `GroupMember.Read.All`; the script verifies tenant and scopes and disconnects in a `finally` block. Safety notes and expected output: [scripts/README.md](scripts/README.md).

## Limits

Fictional users and groups in an isolated lab tenant — not production experience, and no real employee, directory or application was used. Group membership does not prove application authorisation. No MFA, Conditional Access, PIM or access-review outcome is claimed. The joiner's first sign-in was not verified.

## Next stage

Authorised training tenant or a timed Entra ID P2 trial: Conditional Access in report-only mode before enforcement, PIM eligible activation and expiry, and access-review decisions applied and checked — each with negative tests and log proof before any label changes to Implemented.

---

**Rizwan Ahmad** — targeting IAM / identity operations roles in London, Hertfordshire and UK remote/hybrid, building toward Cloud Security Engineering on Microsoft Azure. [LinkedIn](https://www.linkedin.com/in/rizwan-ahmad-iam/)
