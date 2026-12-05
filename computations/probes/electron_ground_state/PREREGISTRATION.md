# G2d (qou-2k68): ground-state family, the LAST state-family attempt

Written 2026-12-05 before the probe was run. Exploration only; nothing wired. Closes the state-based
route whichever way it comes out (coordinator instruction 2026-12-05 18:00Z).

## Family and rule (fixed now)
omega_0(F) = <psi|F|psi>, psi = the normalised lowest eigenvector of H = -sum_i (q - sigma_i)
over the union of all irreps with y_lambda > 0 (two-row shapes), orthogonal form, n in {3,4}.
Filling rule: one vector, the global ground state; no filling parameter. X_k = content of strand k;
L_k = 1/2 <psi|[X_k,[H,X_k]]|psi>; report each k and the sum. Uses Markov weights only to
select which irreps enter (all two-row shapes); no beta.

## Targets
L_U1 = 1/(2 q^3 (q-1)); L_U2 = (q^2+1)^2/(2 q^5 (q^4+1)).

## Judgement (fixed now)
Tracks the target iff the ratio is within 5% of 1 at ALL of q = q0 (1.1099785827513808), 2, 3.
A match at q0 alone is a failure. If no (n, k or sum, target) tracks, the state-based routes
(thermal, content, ground state) are recorded closed negative, scope (a).
