*Let $\mathcal{A}$ be the active set of partitions that dominate the Hoefsmit trace. The difference between the full trace $\mathrm{tr}_M(W)$ and the restricted trace over $\mathcal{A}$ is bounded by:*

$$
  \left| \mathrm{tr}_M(W) - \sum_{\lambda \in \mathcal{A}} W_\lambda \, \mathrm{tr}_{\rho_\lambda}(W) \right|
  \;\leq\;
  C \cdot q^{- \Delta}
$$

*where $\Delta$ is the gap in content norm between the active set and the next-leading partition, and $C$ depends only on the Coxeter length of $W$.*

This bounds the error introduced by truncating the trace to the dominant channels. The algebraic convergence relies on the rapid decay of the quantum dimensions $W_\lambda$ outside the active set. The gap $\Delta$ grows linearly with the strand count $n$, driving the asymptotic suppression of off-shell configurations.

The Lean sibling formalises the geometric error model behind this bound, not the trace-truncation inequality itself. Write the error at Hecke level $k \geq 3$ as $C\,s^{k-3}$, where $C$ is the error at $H_3$ and $s = r^{-1}$ is the per-level contraction. Each further level multiplies the error by $s$, so $r^{k-3}$ times the level-$k$ error returns $C$. For any $C \geq 0$ and any rate $r > 1$ the error is then a geometric sequence with ratio below $1$, and it falls below any positive floor from some level on. The constants $C$ and $r$ are symbols here; the values fitted to the numerical errors at $H_3$, $H_4$ and $H_5$ are given in [the measured comparison](#rem:hecke-convergence-bound-measured-comparison).
