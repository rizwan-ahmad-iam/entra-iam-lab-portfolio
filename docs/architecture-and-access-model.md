# Architecture and access model

## Fictional objects
- Accounts: `LAB Joiner 01`, `LAB Mover 01`, `LAB Leaver 01` and a sign-in test account.
- Groups: `LAB-Sales-Users`, `LAB-App-CRM-Users`, `LAB-Finance-Users`, `LAB-App-FinancePortal-Users`.
- Tenant: an isolated Microsoft Entra ID Free lab directory. No production directory, real employee account or real application was used.

## Access model
- **Joiner:** grant exactly the approved Finance groups; nothing broader by default.
- **Mover:** remove Sales/CRM groups, observe zero memberships, then grant Finance groups. Old and new entitlements never overlap.
- **Leaver:** disable the account, revoke sessions, remove all direct group memberships, then run a fresh sign-in negative test.
- **Verification:** portal state is corroborated in audit and sign-in logs, with read-only Microsoft Graph checks of account state and direct group membership.

## Boundaries
- Group membership is an entitlement input, not proof that an application authorised access.
- A blocked fresh sign-in (50057) does not prove every previously issued token expired everywhere.
- Conditional Access, PIM and access reviews are designed only; Entra ID Free licensing blocks implementation.
- The lifecycle diagram in the main README is an explanatory illustration, not evidence.
