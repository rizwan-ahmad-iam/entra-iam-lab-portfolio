# Results — Lab 08: Microsoft Graph PowerShell — Automation Report

- Status: Planned
- Date (UK):
- Started:  Finished:
- Lab tenant (name only):
- Test user(s)/group(s):

## Expected end state (write BEFORE changing anything)

Expected: the verification criteria below. Confirm the approved tenant, test objects, expected positive/negative outcomes and feature licences before any change. Expected is not observed.

## What I actually did (times + actions)

## Verification
| Check | Expected result | Result |
|---|---|---|
| Least privilege | Only read scopes requested; no write cmdlets | NOT RUN |
| Report produced | Users + groups + app-assignment CSVs created | NOT RUN |
| Spot-check passed | Portal counts match report for sampled items | NOT RUN |
| No raw data published | Only redacted sample in repo; full CSVs gitignored | NOT RUN |
| Session closed | Disconnect-MgGraph ran | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-script-design.png` — Script purpose, required Graph scopes, least-privilege reason, fictional test users/groups/apps, expected report columns.
- [ ] `evidence/redacted/02-before-manual-problem.png` — Manual problem the script solves + expected output (counts/columns) written before running.
- [ ] `evidence/redacted/03-during-powershell-run.png` — PowerShell run + output summary; tenant IDs, real emails, tokens and secrets hidden.
- [ ] `evidence/redacted/04-after-sanitised-report.png` — Sanitised fictional CSV/report sample only (full CSV stays private).
- [ ] `evidence/redacted/05-after-error-handling-portal-check.png` — Error-handling behaviour + portal sample check proving report matches membership/assignments.
- [ ] `evidence/redacted/06-logs-script-readme-sample.png` — GitHub script + README (scopes/usage/safety) + sample fictional report committed; disconnect confirmed.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
