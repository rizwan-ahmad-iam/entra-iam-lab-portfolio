# Joiner onboarding

**Status: Implemented (Microsoft Entra ID Free lab scope), native evidence.**

## Business scenario
A new starter needs exactly the approved Finance access, nothing broader.

## Approved outcome
Enabled fictional account, exactly two Finance groups (`LAB-Finance-Users` and `LAB-App-FinancePortal-Users`), with account creation and both grants visible in the audit log.

## Evidence
![Joiner with exactly two approved Finance groups](../../evidence/selected/01-joiner-exactly-two-finance-groups.png)
*Exactly two assigned security groups. Object IDs masked.*

![Joiner creation and grants in audit log](../../evidence/selected/02-joiner-audit.png)
*Audit log: “Add user” followed by two successful “Add member to group” events.*

## Verification
Portal group state corroborated by the audit log, plus a read-only Microsoft Graph after-state check documented in the [main README](../../README.md) as a text record.

## Limit — what was not proved
First sign-in, password change, MFA enrolment and application access were not verified. A provisioned identity, a working credential and authorised app access are three different checks.

## Lesson
Grant the approved groups only, then prove the grants in the audit log rather than trusting the final portal view.
