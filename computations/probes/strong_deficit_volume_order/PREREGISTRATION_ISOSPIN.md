# Addendum 3 preregistration: do corpus bond-class shares close the heavy-A isospin residual? (before running; scope a, zero fit, nothing wired)
Data: beta thread's per-nuclide counts (PR 13738, commit 0af18081a81; verified edge_unc = b_u*n_pn + b_l*n_like to 1e-8 on spot rows), 1336 nuclides; restricted to A>=91 with a row in rows_cache.
Arms (shares fixed by the beta thread's list, none tuned): M0 (1/2,1/2); M1 (1,1/2); M2 (1,1); M3 (1/2,1); M4 (1/2,0); M5 (0,1/2); C2 = z_D^(n_t/n_e) on both classes. B_arm = share_u*b_u*n_pn + share_l*b_l*n_like + face + tet + hinge - Cc + shell.
Per band 91-150 and 151-250: mean |B_arm-Bame|/Bame, median e/A, Spearman(e/A, I^2).
P1: no arm brings |Spearman(e/A, I^2)| below 0.3 in both bands (so no single constant share pair closes the isospin residual).
P2: M1 lowers mean error vs M0 in both bands (direction), by less than half of M0's error.
P3: C2 remains the lowest-error arm in 91-150 and M1 the lowest in 151-250 (the heavy band where C2 overbinds).
Decision: report all; any arm only a comparison column; no selection of an arm for the model.
