# G2c (qou-2k68): content operators on all strands, thermal state on H_4

Written 2026-12-05 before the probe was run. Exploration only; nothing wired. Follows
`../electron_thermal_state/` (H_3, X = content of strand 3: scope-(a) negative).

## Literature
As in the two sibling PREREGISTRATIONs. Orthogonal (Young/Hoefsmit) form of H_n(q) with
sigma_i eigenvalues q, -1/q; convention-D Markov weights are the two-variable Schur truncation
y_lambda = s_lambda(1,q^2)/(1+q^2)^n (rows <= 2; reproduces y_(3), y_(2,1) of H_3 exactly).

## Object
omega_beta(F) = tau(rho^(1/2) F rho^(1/2))/tau(rho), rho = exp(-beta H), H = -sum_i (q - sigma_i).
Content operator X_k = diagonal content c_k of strand k. L_k = 1/2 omega([X_k,[H,X_k]]).
"All strands": report each L_k (k = 2..n) and their sum. beta in {ln q, 2 ln q, 1}, n in {3,4},
q = q0 (1.1099785827513808) plus q = 2, 3 as shape checks.

## Targets (no data)
L_U1 = 1/(2 q^3 (q-1)); L_U2 = (q^2+1)^2/(2 q^5 (q^4+1)).

## Predictions
P1: n=3, k=3 reproduces the sibling probe. P2: no (n,k,beta) tracks L_U1 or L_U2 across q
(ratio to target within 1e-3 of 1 at all three q). A match at q0 alone is selection against
the target and is reported as such.
