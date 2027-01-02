# Results: the logarithmic Turaev–Viro bridge (rule L)

Script `log_bridge.py`, witness `log-bridge.json`. Exact in q, evaluated at q₀ = 1.10998 in mpmath.
Scale from the bond: s = b_pair / log|Δ₂| = 2.0468 MeV.

| Cell | Rule L (ratio to b_pair) | Production | L in MeV | Production MeV |
|---|---|---|---|---|
| bond | 1 (sets the scale) | 1 | 2.278 | 2.278 |
| face (L0) | **−1.0145** | 1.2204 | −2.311 | 2.780 |
| tet (L0) | **0.4254** | 1.4893 | 0.969 | 3.393 |
| hinge (L0) | 0 | — | 0 | 0.360 |
| hinge (L1, shared edge summed) | — | — | **3.289** | 0.360 |
| octahedron (L1, one diagonal; not scored) | — | — | 8.340 | 5.053 |

Local factors at q₀: Δ₂ = 3.0437, θ(2,2,2) = −3.0934, Tet(2,2,2;2,2,2) = 1.6055, η₁ = 4.9861.

## Against the predictions
- **P1 held.** The face gets the wrong sign, because |θ(2,2,2)| > 1.
- **P2 held.** The tetrahedron gets 0.43 of the bond, against production's 1.49.
- **P3 held.** The summed-label hinge gets 3.29 MeV, 9.1 times production's weight.
- **P4 held.** No variant reproduces the production ratios.

## Reading (scope a)
At spin-1 labels, the logarithm of the Turaev–Viro amplitude does not give production's cell weights: the face has the
wrong sign and the tetrahedron is a third of its size. Together with §24 of `bulk_coefficients_derived` (the ratio
bridge fails by about 60× and the fixed-label connected part is 0), neither natural reading of the state sum, ratio or
logarithm, derives the cell ladder at these labels. The large-spin literature (log|6j| ~ hyperbolic volume) does not
reach spin 1, so this is no contradiction with it.

One curiosity, not used: −log|θ(2,2,2)| / log|Δ₂| = −1.0145, within 1.5 % of −1. The face cumulant nearly cancels the
bond, which is the opposite of what production's face does.

What is left for a bridge is a different labelling of the nucleon edges, for example spin ½ with the triangle
admissibility carried by another strand. That would be a new modelling choice, so it is not tried here.

Nothing is wired.
