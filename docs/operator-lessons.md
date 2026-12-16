# Operator lessons

| Scenario | Lesson |
|---|---|
| Joiner | Account creation, group grants, a working first sign-in and app authorisation are separate checks. Prove each one you claim. |
| Mover | Capture the zero-membership checkpoint between removal and grant; audit order is the proof old access went first. |
| Leaver | Disable, revoke and remove, then run the fresh sign-in negative test. A revocation record alone is not the outcome. |
| Sign-in investigation | 50126 (wrong password) and 50057 (account disabled) look similar to a user and mean opposite things. Read the code before acting. |
| Graph verification | A read-only query confirms current state; it cannot recreate historical checkpoints. Log proof still comes from audit and sign-in logs. |
| Premium controls | Report-only first for Conditional Access; eligible is not active for PIM; a review decision is not a removal until applied and checked. |
