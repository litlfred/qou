# Forward-only versus forward-plus-backward letters in the knot-operator ILP (2026-12-05)

Scope (a): a scope-limited negative. Nothing wired. Issue 12124, PR 12145, beans qou-jn4w, qou-brng.
Preregistration: computations/probes/forward_only_reading3/PREREGISTRATION-ILP.md (pushed before the run).

## Question
Owner 20:49Z: does the spin-orbit act only in the forward direction because of q, since otherwise it would not solve the ILP at the tetrahedron?

## Setup
Corpus ILP (qbeta_knot_operator_ilp_ohara_cost_probe.py): reading-3 feasibility (chi >= 0 on blocks with y > 0), cost = O'Hara energy with the convention-D Markov trace. Under convention D y_(1^3) = 0, so the binding blocks of H_3 are (3) and (2,1). H_3 has no 3-dim irrep (its irreps are 1, 1, 2 dimensional), so "the 3-dim block" does not exist at this strand count. Alphabet A+ = forward letters (sigma, d h I with d=0..), A+- = forward plus backward (sigma^-1). Words of length 2 to 4 on two generators, exhaustive. Control: block traces against the native-free tr_M, max error 6.09e-52.

## Result
| L | A+ min E | A+ feasible | A+- min E | A+- feasible | optimum uses backward letters |
|---|---|---|---|---|---|
| 2 | 1.12809 | 2/4 | 0.915617 | 8/16 | yes |
| 3 | 1.87886 | 8/8 | 1.24145 | 38/64 | yes |
| 4 | 3.19464 | 6/16 | 2.23852 | 96/256 | yes |

Outcome by the preregistered rule: REFUTED. Allowing backward letters is feasible and strictly cheaper at every length, so forward-only is not forced by this ILP.

## Caveats
- The lower cost of sigma^-1 words may be a property of the cost or sign convention (O'Hara trace sign), not a physical preference for backward operators. Not tested.
- Only length <= 4 words on H_3. The 11-letter elements and larger H_n blocks are not covered.
- The ILP has no term scoring contact between adjacent tetrahedra; it only scores feasibility and the pairwise cost.
- Together with the time-step and 2-dim-block results: forward-only matches the factor 1/2 only by construction.
