Let $R$ be a linearly ordered commutative ring, let $A \in R^{m \times n}$, $a \in R^m$ and $c \in R^n$, and consider the primal program
$$
  \min\; c^{\top} x \quad\text{subject to}\quad A x = a, \quad x \ge 0,
$$
and its dual
$$
  \max\; a^{\top} \lambda \quad\text{subject to}\quad \lambda^{\top} A \le c .
$$
If $x \in R^n$ is primal feasible and $\lambda \in R^m$ is dual feasible, then
$$
  a^{\top} \lambda \;\le\; c^{\top} x ,
$$
so the duality gap $c^{\top} x - a^{\top} \lambda$ is non-negative.

Every dual-feasible point therefore certifies a lower bound for the primal optimum; it follows at once that a primal point and a dual point with equal objectives are both optimal. This half of duality is an identity followed by a sign check, so it needs no division and no completeness: it holds over every linearly ordered commutative ring, for instance $\mathbb{Z}$ and $\mathbb{Q}$.
