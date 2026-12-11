# Preregistration: bridge-edge share against number of tetrahedra joined (scope a, nothing wired)
Baseline: production S0 (edge share 1/2), cells unchanged, corpus coulomb_energy_mev (not lattice coul_beta), folded-Yukawa shell. Uses the S0 baseline, not the ladder baseline (PR 12275 not on this branch).
Definition (mine): bridge edge = edge in no tetrahedron; n_b(e) = number of distinct tetrahedra containing at least one endpoint of e.
Measurement: for 8Be, 12C, 16O, 20Ne set one flat share s_b on all bridge edges (others 1/2) and bisect s_b so that D(n alpha) = AME. Report s_b and mean n_b per nucleus.
Hypothesis H1 (from the bridge-symmetry thread, 3/8 weight independent of n): s_b is the same for all four and near 3/8*(1/2) ~ 0.19 relative to 1/2... i.e. s_b/0.5 ~ 0.375.
Falsified if s_b varies by more than a factor 1.5 across the four, or s_b trend with mean n_b is monotone.
Also report per-edge bridge energy at s_b grouped by n_b. Diagnostic only: s_b is solved against AME, so it is a fit and is not a rule.
