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
