*Parts 1 and 2* (`quark_crossing_eigenvalue_diff`). Expand the right-hand sides and use $q_Wq_W^{-1} = q_Vq_V^{-1} = 1$: for example $-q_W^{-1}q_V^{-1}(q_W^2 - q_V^2) = -q_V^{-1}q_W + q_W^{-1}q_V$. Substituting $q_W = q_V$ (so $q_W^{-1} = q_V^{-1}$ by uniqueness of inverses) gives $-q_Vq_V^{-1} = -1$ for both mixed eigenvalues; substituting $q_W = q_V^{-1}$ (so $q_W^{-1} = q_V$) gives $q_V^{-1}q_V = 1$ for both pure eigenvalues and $-q_V^{-2} + q_V^2$ for the mixed difference.

*Part 3* (`quark_mixed_degeneracy_iff_eq`). The inverses $q_V^{-1}, q_W^{-1}$ are positive, and so is $q_W + q_V$, so by part 1 the difference $\lambda_{+-} - \lambda_{-+}$ has the sign of $q_V - q_W$ and vanishes exactly when $q_W = q_V$.

*Part 4* (`quark_mixed_degeneracy_iff_eq`). For $q_V > 1$, $q_V^{-1} < 1 < q_V$, so $q_V^{-2} < q_V^2$.
