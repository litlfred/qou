Let $R$ be a linearly ordered commutative ring in which the product of two positive elements is positive, for instance $\mathbb{Z}$, $\mathbb{Q}$ or $\mathbb{R}$. Let $n, m$ be natural numbers, let $\langle Y, Z \rangle = \operatorname{tr}(Y Z)$ for $n \times n$ matrices over $R$, and call an $n \times n$ matrix $M$ positive semidefinite, $M \succeq 0$, when it is symmetric and $v^{\top} M v \ge 0$ for every $v \in R^n$. Fix $n \times n$ matrices $C, A_1, \ldots, A_m$ over $R$ and $b \in R^m$, and consider the primal program
$$
  \min\; \langle C, X \rangle \quad\text{subject to}\quad \langle A_i, X \rangle = b_i \ (1 \le i \le m), \quad X \succeq 0,
$$
and its dual
$$
  \max\; \sum_{i=1}^{m} b_i\, y_i \quad\text{subject to}\quad \sum_{i=1}^{m} y_i\, A_i + S = C, \quad S \succeq 0 .
$$

1. If $S \succeq 0$ and $X \succeq 0$, then $\langle S, X \rangle \ge 0$.
2. *(Weak duality.)* If $X$ is primal feasible and $(y, S)$ with $y \in R^m$ is dual feasible, then
$$
  \sum_{i=1}^{m} b_i\, y_i \;\le\; \langle C, X \rangle .
$$
3. *(Zero-slack certificate.)* If moreover $\langle S, X \rangle = 0$, then $\sum_i b_i\, y_i = \langle C, X \rangle$, and the pair is optimal on both sides: no primal value lies below $\sum_i b_i y_i$ and no dual value lies above $\langle C, X \rangle$.

Part 3 is a certificate, not an existence statement. It does not say that an optimal pair with zero slack exists; that needs a constraint qualification and is not claimed here.

Since the statement holds over $\mathbb{Q}$ and over $\mathbb{Z}$, a certificate with rational or integral entries is checked in exact arithmetic, without any reference to the real numbers.
