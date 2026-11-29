**Proof sketch.** The argument establishes attainment of the primal optimum; strong duality is obtained only under an unverified strict-feasibility (Slater) hypothesis, and the displayed dual carries no multipliers for the adjacent-pair constraints of item 2, so it is the Lagrangian dual of the primal only when those constraints are inactive.

The program is a semidefinite program over the symmetric cone
$\mathbb{S}_+^N$, $N = \dim_R H_n(R, q)$, and existence/attainment of
the optimum is standard convex duality.

1. **The feasible set is a compact spectrahedron and the objective
   is bounded below.** The normalisation $\mathrm{tr}(\Phi) = n_{\mathrm{target}}$
   together with $\Phi \succeq 0$ confines $\Phi$ to a bounded slice of
   the PSD cone, on which the linear objective $\langle T, \Phi\rangle$
   attains its minimum $\Phi^\star \succeq 0$.

2. **Slater $\Rightarrow$ strong duality.** Under the strict-feasibility
   hypothesis (a $\Phi_0 \succ 0$ strictly
   satisfying every per-block and $2\times2$ pair constraint, available
   at generic $q$ where $|q + q^{-1}| > 0$), the conic-duality theorem
   gives strong duality — the dual SDP is solvable, $\mathrm{primal} =
   \mathrm{dual}$, and the complementary-slackness identity
   $\Phi^\star(y_0^\star I + \sum_\lambda y_\lambda^\star \pi_\lambda - T) = 0$
   certifies optimality (\cite{boyd-vandenberghe-2004}, §5.9). The shadow prices
   $y_\lambda^\star \ge 0$ are exactly the dual variables of the
   per-block Frobenius-positivity constraints of the program above.

The result is conditional on the strict-feasibility (Slater) hypothesis,
and the conic-duality step is cited from the standard theory rather than
proved here. $\square$
