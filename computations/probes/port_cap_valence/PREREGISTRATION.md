# Preregistration: is the production port cap the valence budget? (2026-12-05)
Follows PR 12113 (colour-singlet weight 0 at z_D; production reaches the singlet by min(1,3/deg)). Scope (a),
nothing wired, AME not used at all. Production radial FCC ordering (layers=False). mpmath, 50 dps, no float64.
Quantity: production edge weight c_uv = sqrt(cap_u cap_v), cap = min(1, 3/deg). Valence budget (proved in
`BondPortNeutrality`): a bond uses one strand at each end; a nucleon has 3 strands, so its load
L_v = sum_{u~v} c_uv must be <= 3, and total S = sum_e c_e <= 3A/2.
Grid A in {4,8,16,28,40,56,80,140,208}; 3 numbers per A (S/(3A/2), max L_v, count of v with L_v > 3). 27 numbers.
P1 interior vertices (deg 12, all neighbours deg 12) have L_v = 3 exactly.
P2 vertices with L_v > 3 exist at the surface for large A (the geometric-mean cap does not enforce the budget).
P3 S/(3A/2) < 1 for large A is not predicted; reported either way.
Classification: a violation count > 0 is scope (a) about the production formula, not a derivation of a replacement.
