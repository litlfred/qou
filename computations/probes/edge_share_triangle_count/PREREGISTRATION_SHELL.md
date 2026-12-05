# Preregistration 3: shell term included; exponent per fused cell (committed before the run)

Coordinator go 2026-12-05 20:34Z. Energy = s*E_edges(uncapped, PR 12115) + cells(bond_share=0) - Coulomb_beta + shell, where Coulomb_beta and shell = (b_pred_belt_occ - b_pred_beta) come from evaluate(Z,N) (production, cert. at working precision). Shell and Coulomb are NOT reproduced independently of the evaluator.
Counts seen before writing (non-target): (n_e, n_t, n_tet) = A=3 (3,1,0), A=4 (6,4,1), A=8 (18,14,2), A=16 (48,44,7), A=24 (79,77,17), A=40 (150,156,29).
Rules, 0 parameters:
- R0 1/2, R1 z_D, N1 z_D^min(1,n_t/n_e) (from file 2).
- N5 z_D^min(1,(n_t+n_tet)/n_e): a Markov step per completed cell, faces and fused tetrahedra both count.
- N6 z_D^min(1, 6 n_tet/n_e): only fused tetrahedra count, each covering its 6 edges.
Prediction declared now: N5 and N6 move 4He the WRONG way relative to N1 (4He wants a larger share); if shell does not repair 4He for N1, the per-cell exponent does not either.
Criteria: C1 light (2H,3H,3He,4He) within 10 %; C2 wins vs R0 >= 60 % and |median signed| <= 5 % over A=5..40, B/A>=5 (all and Z!=N); C3 per-A medians (A>=7) within 10 %. 3 rules x 3 criteria = 9 checks.
