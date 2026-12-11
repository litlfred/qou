# Preregistration 5: N1 inside the production capped assembly (committed before the run)
Coordinator 2026-12-05 20:36Z. Tests whether the 4He miss of N1 (-18.8 %) is the uncapped-edge decomposition.
Columns, corpus Coulomb `coulomb_energy_mev`, shell 0 for A<=40:
- P  production: evaluate()["b_strong_MeV"] - coulomb (edges with port caps c_e, capped cells). Reference, 0 share rule.
- U  uncapped (as before): s*S_uncapped + cells(bond_share=0) - coulomb.
- K  N1 inside capped cells: N1*S_uncapped + (b_strong - sum_e c_e w_e) - coulomb ("capped cells, N1 edges").
Diagnostic: s_eff = sum_e c_e w_e / S_uncapped per nucleus (what share the cap implies) vs N1 and z_D.
Criteria: C1 light 2H,3H,3He,4He within 10 %; C2 over A=5..40 B/A>=5: median |err| of K <= that of P, and |median signed| <= 5 %; C3 per-A band <=10 %. Declared prediction: if K matches P at 4He (|err| <= 10 %), the miss was the decomposition; if K ~ U (-19 %), it is the share.
