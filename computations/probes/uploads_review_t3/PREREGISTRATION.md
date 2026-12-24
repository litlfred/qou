# Preregistration (written before the probe ran)

Slice 3 of the qou-private upload backlog (issue 12178).

- P1 (Conway-Sloane 1997, FCC coordination sequence): breadth-first search on the FCC contact graph returns shell sizes S(n) = 10 n^2 + 2 for n = 1..6 and ball sizes (2n+1)(5n^2+5n+3)/3. Pass = exact integer match.
- P2 (Foster mean, scope-(a) test of "edge share = effective resistance"): for a connected contact graph with A sites and E edges, the mean unit-conductance effective resistance over edges is exactly (A-1)/E (Foster's theorem). The uniform edge share s* measured in PR 12151 falls from 0.98 (2H) to 0.614 (A >= 28). Prediction: (A-1)/E equals 1 at A = 2 and stays below 0.35 for compact FCC clusters with A >= 28, so effective resistance cannot be the uniform share at large A. Pass = both statements hold.
- P3: see PREREGISTRATION_P3.md.
- No parameter is fitted. Integer counts and one exact identity only. Nothing is wired.
