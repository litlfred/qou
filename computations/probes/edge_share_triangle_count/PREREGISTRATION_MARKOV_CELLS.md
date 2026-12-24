# Preregistration 6: which cell count gives the exponent of N1? (committed before the run)

Coordinator 2026-12-05 22:24Z: PR 12238 found z_D^(n_t/n_e) gives mean 3.92 % over 2542 nuclei vs 6.11 % production; exponent not derived.
Argument under test (a reading, not a proof): the weight of a complex is one Markov step z_D per cell, i.e. W = z_D^(n_cells); energy is additive over edges, so the per-edge share is the geometric mean s = W^(1/n_e) = z_D^(n_cells/n_e). With n_cells = n_t this is N1. The step "one Markov step per triangle" is the assumption; Markov's own property tau(x sigma_n) = z tau(x) adds one step per added STRAND, not per triangle, so this is not derived from it.
Cell counts, all from the PR 12115 complex, declared now:
- M1 n_t (= N1).  M2 n_t + n_tet.  M3 n_tet.  M4 n_f = n_t - 3 n_tet (four faces of a tetrahedron fused into one cell).  M5 n_t - n_tet.
Predictions declared now: M4 raises 4He (n_f=1, s = z_D^(1/6) = 0.92) but over-binds the bulk (A=40: 69/150 -> s ~ 0.80); M3 gives s near 1 for A<=8 and fails the bulk; M1 and M2 as measured before (bulk unbiased, 4He -19/-21 %).
Setup as addendum 4: A=2..40, B/A>=5 for A>4, corpus coulomb_energy_mev, uncapped edges + cells, shell 0. 0 parameters. Criteria: C1 2H,3H,3He,4He within 10 %; C2 |median signed| <=5 % and wins vs 1/2 >=60 % (A=5..40); C3 per-A holdout band <=10 %. 5 rules x 3 = 15 checks. Derivation criterion: a count is "derived" only if a Lean-checkable statement ties it to tau's Markov property; none is claimed here.
