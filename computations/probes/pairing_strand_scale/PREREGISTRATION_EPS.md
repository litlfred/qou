# Preregistration 19 — the unit eps of the pairing level G*A = dim_q(27) * eps

Refs #12121 (qou-r6r0). Scope (a), nothing wired. Committed before the probe runs.

## Question
The level match used eps = b_pair * w_like / 4 = 0.449 MeV (PR 12115 reading R-a). Is the factor 1/4 derived, or could the doublet-pair normalisation be the quantum one, 1/[2]^2 = y_(1,1) = q^2/(q^2+1)^2 (0.2473, not 0.25)? Consistency argument (stated before computing): the level already uses quantum dimension dim_q(27), so the per-state unit should use quantum, not classical, doublet counting.

## Trials (3, exact, zero-fit; q0 proton pin; evaluator values b_pair, w_like from tetrahedral_3d_simplicial_binding.py)
- E1 eps = b_pair*w_like/4 (as used, 0.449).
- E2 eps = b_pair*w_like*y_(1,1).
- E3 eps = b_pair*y_(1,1) (no like-weight).
Window (from the earlier wide-band need 28.5-31 x 0.449 MeV, from AME bands, comparison only): level dim_q(27)*eps in [12.80, 13.92] MeV.
Disclosure: 0.449 itself and the window were set in earlier preregistrations; E2 is a refinement of the factor 4 chosen by consistency, and its closeness to the window centre is NOT evidence (selection risk: 3 trials, one a given). Predicted: E1 and E2 both land in the window (both are inside by construction of the width); E3 fails.
