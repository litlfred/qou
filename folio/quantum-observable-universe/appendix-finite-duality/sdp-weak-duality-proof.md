*Part 1.* The idea is to rotate $S$ to a diagonal matrix, where the claim becomes a sum of products of non-negative numbers. Since $S$ is real symmetric, the spectral theorem gives an orthogonal matrix $U$ and real eigenvalues $\lambda_1, \ldots, \lambda_n$ with $S = U \operatorname{diag}(\lambda) U^{\top}$; since $S \succeq 0$, each $\lambda_k = u_k^{\top} S u_k \ge 0$ for the unit eigenvector $u_k$. The trace is invariant under cyclic permutation of a product, so
$$
  \operatorname{tr}(S X) = \operatorname{tr}\bigl(U \operatorname{diag}(\lambda)\, U^{\top} X\bigr) = \operatorname{tr}\bigl(\operatorname{diag}(\lambda)\, P\bigr) = \sum_{k=1}^{n} \lambda_k\, P_{kk}, \qquad P := U^{\top} X U .
$$
The matrix $P$ is again positive semidefinite, because $v^{\top} P v = (U v)^{\top} X (U v) \ge 0$. A diagonal entry of a positive semidefinite matrix is a value of its quadratic form, $P_{kk} = e_k^{\top} P e_k \ge 0$. Each term $\lambda_k P_{kk}$ is therefore a product of two non-negative reals, and so is their sum.

*Part 2.* The whole argument is one identity: the duality gap equals the slack pairing. Substitute the primal constraints into the dual objective and use that $\langle \cdot, X \rangle$ is linear in its first argument:
$$
  \sum_i b_i\, y_i = \sum_i y_i \langle A_i, X \rangle = \Bigl\langle \sum_i y_i A_i,\, X \Bigr\rangle = \langle C - S, X \rangle = \langle C, X \rangle - \langle S, X \rangle .
$$
The third equality is the dual constraint solved for $\sum_i y_i A_i$. By part 1, $\langle S, X \rangle \ge 0$, so subtracting it can only decrease $\langle C, X \rangle$, which is the claim.

*Part 3.* The same identity with $\langle S, X \rangle = 0$ gives $\sum_i b_i y_i = \langle C, X \rangle - 0 = \langle C, X \rangle$. This step uses only the feasibility equations and the zero slack. The bound of part 2 then shows that both points are optimal: any primal feasible $X'$ has $\langle C, X' \rangle \ge \sum_i b_i y_i = \langle C, X \rangle$, and any dual feasible $(y', S')$ has $\sum_i b_i y'_i \le \langle C, X \rangle = \sum_i b_i y_i$.
