**Proof.** The program is a semidefinite program over the symmetric cone
$\mathbb{S}_+^N$, $N = \dim_R H_n(R, q)$, and existence/attainment of
the optimum is standard convex duality.

1. **The feasible set is a compact spectrahedron and the objective
   is bounded below.** The normalisation $\mathrm{tr}(\Phi) = n_{\mathrm{target}}$
   together with $\Phi \succeq 0$ confines $\Phi$ to a bounded slice of
   the PSD cone, on which the linear objective $\langle T, \Phi\rangle$
   attains its minimum $\Phi^\star \succeq 0$.

2. **The Lagrangian dual.** Attach $y_0 \in \mathbb{R}$ to the
   normalisation, $y_\lambda \ge 0$ to item 1, $Z_i \succeq 0$ to item 2
   and $S \succeq 0$ to $\Phi \succeq 0$. Using
   $\langle Z_i, P_i^{\top}\Phi P_i\rangle = \langle P_i Z_i P_i^{\top}, \Phi\rangle$,
   the Lagrangian is
   $n_{\mathrm{target}} y_0 + \langle T - y_0 I - \sum_\lambda y_\lambda \pi_\lambda - \sum_i P_i Z_i P_i^{\top} - S, \Phi\rangle$,
   which is bounded below in $\Phi$ exactly when the bracket vanishes;
   eliminating $S \succeq 0$ gives the displayed dual. Item 2 is
   redundant, since $P_i^{\top}\Phi P_i$ is a principal submatrix of
   $\Phi \succeq 0$.

3. **Slater $\Rightarrow$ strong duality.** Under the strict-feasibility
   hypothesis of the statement, the conic-duality theorem
   gives strong duality — the dual SDP is solvable, $\mathrm{primal} =
   \mathrm{dual}$, and the complementary-slackness identity
   $\Phi^\star(T - y_0^\star I - \sum_\lambda y_\lambda^\star \pi_\lambda - \sum_i P_i Z_i^\star P_i^{\top}) = 0$
   certifies optimality (\cite{boyd-vandenberghe-2004}, §5.9). The shadow prices
   $y_\lambda^\star \ge 0$ are exactly the dual variables of the
   per-block Frobenius-positivity constraints of the program above. $\square$
