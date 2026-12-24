# Preregistration: pair-Schur route to the two-coupling A-law, with the corpus edge weights

Written before any run. Scope (a); comparison only; nothing wired. Follows PR 13819 (R2 was not runnable for lack of a weight family).

## Literature first
Kron reduction / effective resistance (Kron 1939; Klein-Randic 1993: R_uv = P_uu + P_vv - 2 P_uv with P the Laplacian pseudo-inverse; Dorfler-Bullo 2013). Weights are NOT chosen here: the corpus weight family is c_uv = sqrt(cap_u cap_v), cap = min(1, 3/deg), on the production fcc shell graph (audit `2026-12-05-port-cap-is-the-valence-budget.md`, builder `tetrahedral_3d_simplicial_binding.build_fcc_shell_ordering`). That family is derived in the corpus as the strand budget; this probe only uses it.

## Question
Does the Schur-complement (effective) conductance of a bonded pair in the weighted production graph, averaged over bonded pairs, C_eff(A), give an A-law for g_needed(A)/E0 = 85.4, 80.2, 55.0, 32.3 at A = 28, 65, 120, 200?

## Test
Compute C_eff(A) = mean over edges of 1/R_uv (and the alternative mean-R based value 1/mean R). Pass bar (as earlier A-law tests, set before running): spread of g_needed/C_eff <= 1.3 over the four bands. A law that merely decreases is not a pass. Also report the unweighted (c = 1) graph as a control, and the trivial law 1/(A-1) for comparison.

## Failure
If the spread is above 1.3 for the weighted graph, report a scope-(a) negative; the weight family does not turn the Schur route into an A-law and g stays U-1. A pass still leaves the level (a per-pair scale) unexplained, which the earlier audit shows is the U-1 premise.
