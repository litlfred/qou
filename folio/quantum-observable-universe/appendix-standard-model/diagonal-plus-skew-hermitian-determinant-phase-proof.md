*Part 1* (`bring_skew_hermitian_det_exact`). Expand the determinant along the first row with $M_{21} = -\bar k_{12}$, $M_{31} = -\bar k_{13}$, $M_{32} = -\bar k_{23}$ and collect real and imaginary parts: each product $k\bar k$ contributes $|k|^2$ to the real part, and the triple product $-k_{12}k_{23}\bar k_{13}$ together with its conjugate contributes $-2\operatorname{Im}(k_{12}k_{23}\bar k_{13})$ to the imaginary part.

*Part 2* (`bring_nnn_cp_leakage_iff`). By part 1, since $2x = 0$ forces $x = 0$ in a strictly ordered ring.

*Part 3* (`bring_nearest_neighbor_strong_cp_protection`; `real_deck_invariant_quark_det_pos` is the special case of real triple products). With $k_{13} = 0$ the imaginary part vanishes and the real part is $d_1d_2d_3$ plus nonnegative terms, so it is positive. A product of two real positive elements of $R[i]$ is real and positive.

*Part 4* (`u1a_fujikawa_chiral_rotation_invariance`). $\bar u u = |u|^2 = 1$, hence $\bar u^3u^3 = 1$, and multiplication in $R[i]$ is commutative and associative.
