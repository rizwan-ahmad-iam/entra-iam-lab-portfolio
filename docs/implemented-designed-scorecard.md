# Implemented / Designed / Blocked scorecard

“Implemented” means the change was made in the isolated Entra ID Free lab and verified in native screenshots or logs. “Designed” is a plan, not a tenant outcome.

| Area | Status | Evidence in this repository | Boundary |
|---|---|---|---|
| Joiner onboarding | Implemented | Two Finance groups; creation and grants in audit log | First sign-in, MFA and app access not verified |
| Mover department transfer | Implemented | Before → zero → after group states; audit removal-before-grant order | App authorisation not proved by membership |
| Leaver offboarding | Implemented | Zero groups; fresh sign-in denied 50057 | Universal token expiry and app teardown not proved |
| Sign-in investigation | Implemented | 50126 wrong-password detail; timestamped recovery timeline | Not MFA, Conditional Access or password-reset proof |
| Read-only Graph verification | Implemented, text record | Documented in main README; repeatable script in `scripts/` | No native terminal screenshot published |
| Conditional Access | Designed — licence-blocked | Design summary in `labs/05-premium-controls-designed/` | No policy created or enforced |
| PIM | Designed — licence-blocked | Design summary in `labs/05-premium-controls-designed/` | No eligible assignment or activation |
| Access reviews | Designed — licence-blocked | Design summary in `labs/05-premium-controls-designed/` | No review created, decided or applied |
| Azure CLI verification | Not included | — | No live Azure CLI output claimed |

## Verified log points (16 December 2026, UTC)
- Leaver fresh sign-in denied with error **50057** at 17:28:28, after disable, session revocation and group removals.
- Sign-in investigation: error **50126** at 17:36:00, correct-password step at 17:36:10, successful sign-in at 17:36:12.
