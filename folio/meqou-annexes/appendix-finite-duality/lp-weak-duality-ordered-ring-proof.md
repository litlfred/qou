Substitute the primal constraints into the dual objective and exchange the two finite sums:
$$
  a^{\top} \lambda = \sum_{i} \Bigl( \sum_{j} A_{ij}\, x_j \Bigr) \lambda_i = \sum_{j} \Bigl( \sum_{i} \lambda_i\, A_{ij} \Bigr) x_j .
$$
In the $j$-th term the bracket is at most $c_j$ by dual feasibility, and it is multiplied by $x_j \ge 0$, which preserves the inequality in an ordered ring. Summing over $j$ gives $a^{\top} \lambda \le \sum_j c_j x_j = c^{\top} x$. Subtracting $a^{\top}\lambda$ from both sides is the statement that the gap is non-negative.

Suppose now that $a^{\top}\lambda = c^{\top}x$. For any other primal-feasible $y$ the inequality gives $c^{\top}x = a^{\top}\lambda \le c^{\top}y$, so $x$ is optimal; for any other dual-feasible $\kappa$ it gives $a^{\top}\kappa \le c^{\top}x = a^{\top}\lambda$, so $\lambda$ is optimal.
