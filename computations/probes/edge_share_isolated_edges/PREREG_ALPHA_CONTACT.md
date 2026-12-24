# Preregistration: alpha-contact term (written before any run)

Coordinator ask 23:34Z. Scope (a), mpf only, corpus coulomb_energy_mev, shell as production, base share = merged production 1/2 (S0).

Definition of cluster membership (from the evaluator complex, comp["tet_caps"]): a cluster is a tetrahedron (i,j,k,m). An edge's tetra count n_t(e) = number of tetrahedra containing both endpoints. Classes: intra (n_t = 1), shared (n_t >= 2: lies in two clusters), bridge (n_t = 0: joins nodes outside a common cluster). 8Be: 2 tets sharing edge (0,1); 11 edges in tets (10 intra + 1 shared), 7 bridges (0-6, 1-7, 2-6, 2-7, 4-6, 4-7, 6-7). 4He: 6 intra, 0 bridge. The rule acts only in complexes with >= 2 tetrahedra (a cluster contact exists); complexes with 0 or 1 tetrahedron are unchanged (so 2H, 3H, 3He, 4He are identical to S0).
Variants:
 A0 (saturated contact): bridge edges contribute 0 (the contact between clusters is saturated), others at 1/2.
 A1 (shared edge counted once): shared edges get share (1/2)/n_t(e); bridges at 1/2.
 A01: both.
Predictions, from edge counts only (no energies computed): per-edge strong energy at share 1/2 is about 6.35/6 = 1.06 MeV in 8Be (the D excess is 6.35 over 6 extra edges), so A0 removes about 7 x ~1.0 = ~7 MeV: D(8Be) ~ -3 (overshoot, below -1.5). A1 removes about 0.5 MeV: D(8Be) ~ +3.9, not repaired. A01 ~ -3.5. For 12C-20Ne A0 overshoots too (bridges grow with A). So I expect A0 to fail the primary by overshoot and A1 to fail by being too small.
Criteria (same as PREREG_SATURATION): primary = |D(8Be) - AME(-0.09)| <= 1.5 MeV and 12C, 16O, 20Ne within max(3 MeV, 25% of AME); secondary = 2548-nucleus weighted error <= 4.56% (S0) and 4He error no worse than -28.7% by more than 2 points. Supported only if both pass.
Caveat: cluster = tetrahedron is a definition adopted here; the corpus does not state that alpha clusters are the evaluator's tetrahedra. Whatever the outcome, no Conditional row.
