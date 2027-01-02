[The least total hook length](#prop:binding-period-involution-statistic-hook-minimum) $H_{\min}(n)$ of a partition of $n$ is attained by a staircase, or a staircase with some cells added on its outer diagonal. This page bounds from below how much larger the total hook length is for other partitions. The excess is at least about half the square of the difference in the number of rows, or of columns.

*Notation.* For a partition $\lambda = (\lambda_1 \ge \lambda_2 \ge \dots)$ let $H(\lambda) = \sum_{c \in \lambda} h(c)$ be the sum of its hook lengths, and $\ell(\lambda)$ the number of its rows. Let $\delta_k = (k, k-1, \dots, 1)$ and $T_k = k(k+1)/2$.

1. *Let $\lambda$ be a partition of $n = T_k + r$ with $0 \le r \le k$. Then*
$$
  H(\lambda) \;\ge\; H_{\min}(n) + \tfrac{1}{2} \bigl( (\ell(\lambda) - k)^2 - r \bigr) .
$$
*The same is true with the number of columns $\lambda_1$ in place of $\ell(\lambda)$.*

2. *Let $\lambda$ be a partition of $T_k$, and let $u_i = \lambda_i - (\delta_k)_i$, where missing rows count as $0$. Then*
$$
  H(\lambda) - H(\delta_k) \;=\; \tfrac{1}{2} \sum_{i \ge 1} u_i^2 \;+\; \sum_{i \ge k+2} (i - k - 1)\, \lambda_i .
$$
*So $\delta_k$ is the only partition of $T_k$ with the least total hook length.*

By item 1, a partition with the least total hook length has $(\ell(\lambda) - k)^2 \le r \le k$. So its number of rows differs from $k$ by at most $\sqrt{k}$.

*Example.* For $n = 6$, $k = 3$, the staircase $(3, 2, 1)$ has $H = 14$. For $(2, 2, 2)$ we have $u = (-1, 0, 1)$ and $H = 15$. For one row, $H = 21$. For one row, item 1 gives at least $16$ from the number of rows and $19$ from the number of columns, and item 2 gives $14 + \tfrac{1}{2}(9 + 4 + 1) = 21$.

**Earlier work.** The formula $H(\lambda) = \sum_i (i - 1) \lambda_i + \sum_j (j - 1) \lambda'_j + n$, from which all this follows, is standard; see Macdonald \cite{macdonald1995}. We know no source for the two items, but they are elementary.
