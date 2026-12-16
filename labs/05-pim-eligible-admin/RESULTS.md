# Results — Lab 05: PIM — Eligible Admin Access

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
| No permanent admin | Before: no active admin role | NOT RUN |
| Eligible assignment exists | Eligible, time-bound, low-privilege role | NOT RUN |
| Activation controlled | Justification (+ MFA if set), max 1 hour | NOT RUN |
| Active window proven | Active role shows end time | NOT RUN |
| Access ended | Deactivated/expired and back to eligible; audit log entries present | NOT RUN |

## Script output (paste read-only verification output here)
```text

```

## Problems / surprises

## Conclusion in my own words (3–5 sentences, no copy-paste)


## Evidence checklist (redacted copies only)

- [ ] `evidence/redacted/01-creating-role-design.png` — Role chosen, why it is least privilege, eligible duration, justification/approval/MFA settings.
- [ ] `evidence/redacted/02-before-eligible-not-active.png` — Eligible assignment present, active role ABSENT, privileged access unavailable if safely testable.
- [ ] `evidence/redacted/03-during-activation-request.png` — Activation request with fictional justification, approval if configured, start/end time.
- [ ] `evidence/redacted/04-after-active-window.png` — Role active during the window, with end time visible.
- [ ] `evidence/redacted/05-after-inactive-expired.png` — Role inactive/expired after duration or deactivation — state which; never claim expiry if you deactivated.
- [ ] `evidence/redacted/06-logs-pim-audit.png` — PIM activation/audit record + expiry proof; script output or licence block recorded.


## Limits and lesson

- Limits (licence, scope, what was NOT tested and why):
- Lesson learned (my own words):
- Showcase use (GitHub / LinkedIn Featured / JML case / governance / operations):
