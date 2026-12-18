# Preregistration: which bond graph? literature map + complete-graph test at A = 3, 4 (EXPLORATION), 2026-12-13

Scope (a); nothing wired; raw stays default. Written before running `framed_complete_graph.py`.

## Literature first (corpus grep, six paths; not exhaustive over library/)
* `docs/audits/2026-07-11-mnk-coordination-graph-body-order-tower.md`: "max-binding selects one graph" refuted; coordination is a body-order tower, not one graph (qou-v0yw, open).
* qou-556v (completed): every degree-bounded bond graph has at most linear Coulomb; `QOU.Mass.CoordinationSaturation`: the complete graph gives unbounded B/A = eps(A-1)/2, excluded structurally; bounded degree needed. `ChainBondOrderDependence`: chain sum is arrangement-invariant iff L_pp = L_pn = L_nn.
* qou-48is (todo): the nucleon ordering p..pn..n is an unlicensed choice; tr_M depends on it at O(10 %) for A >= 3.
Conclusion of the map: no derived rule for the bond graph exists in the corpus; the single-graph question was reframed, not closed.

## Candidate rule (derived from symmetry, not fitted)
The only graph on A labelled nucleons invariant under all relabellings is the complete graph K_A. If the bond graph is to be independent of nucleon labelling (orbit identity extended across species), it must be K_A. For A <= 3, K_A has degree <= 2 and is compatible with saturation; for A >= 4 degree A-1 >= 3 and saturation excludes it at large A.

## Predictions fixed in advance
1. A = 3: K_3 is the triangle already run (3H 8.364, 3He 8.153 MeV framed).
2. A = 4 (4He, ordering p p n n), K_4 = 6 bonds built by the same conjugation rule with the production letter of each pair type: framed binding differs from the chain's 8.860 MeV and is word-sensitive. Control N = 0 reproduces raw.
3. Whether K_4 framed binding overshoots AME 28.296 MeV is reported either way; no tuning, no other graph.
4. Reading rule: K_A is "consistent with the data" only if framed error < 10 % at A = 4; either outcome is reported as scope (a), and neither adopts or excludes the rule (saturation is the structural exclusion at large A, not this probe).
