# Mover department transfer

**Status: Implemented (Microsoft Entra ID Free lab scope), native evidence.**

## Business scenario
A department transfer must not leave the previous department's access behind. The risky part of a mover event is not granting the new access; it is forgetting to remove the old access.

## Approved outcome
Sales/CRM groups removed first, an observed zero-membership checkpoint, then exactly two Finance groups, with title/department updated and the audit log showing removals before grants.

## Evidence
![Mover before: Sales and CRM groups](../../evidence/selected/03-mover-before-sales-crm.png)
*Before: LAB-App-CRM-Users and LAB-Sales-Users. Object IDs masked.*

![Mover checkpoint: zero memberships](../../evidence/selected/04-mover-zero-memberships.png)
*Checkpoint: “Not a member of any groups” — old access fully removed before any new grant.*

![Mover after: only Finance groups](../../evidence/selected/05-mover-after-finance.png)
*After: only the two Finance groups.*

![Mover audit ordering](../../evidence/selected/06-mover-audit-order.png)
*Audit log order: both “Remove member from group” events precede both “Add member to group” events.*

## Verification
Before, zero and after group states corroborated by audit-log ordering, plus a read-only Microsoft Graph after-state check documented in the [main README](../../README.md) as a text record.

## Limit — what was not proved
Application authorisation and fresh sign-in behaviour were not proved. Group membership is not, by itself, proof of app access.

## Lesson
Remove before grant, and capture the zero-membership checkpoint so the order is provable later.
