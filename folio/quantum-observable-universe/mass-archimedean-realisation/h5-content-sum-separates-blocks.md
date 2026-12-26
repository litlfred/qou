*Let $R$ be a commutative ring and $q, q' \in R$ with $qq' = 1$. For a partition $\lambda \vdash 5$ put*

$$
C_\lambda(q) = \sum_{\square \in \lambda,\ \square \ne (1,1)} \big(q^{2c(\square)} - 1\big),
$$

*where $c(\square)$ is the content (column minus row) and $q^{-1}$ means $q'$. Write $w_k = q^k - q'^k$ and $g = q + q' - 2$.*

1. *Transposition is the exchange $q \leftrightarrow q'$: $C_\lambda(q') = C_{\lambda'}(q)$. The self-conjugate partition has $C_{(3,1,1)} = g(g + 4)(g^2 + 4g + 5)$, and $C_{(4,1)} - C_{(2,1,1,1)} = w_4 + w_6$.*
2. *Along $(5), (4,1), (3,2), (3,1,1), (2,2,1), (2,1,1,1), (1^5)$ the differences of consecutive entries, each earlier one minus the next, are $C_{(5)} - C_{(4,1)} = q^3 w_5$, then $q^3 w_3$, $q'^2 w_2$, $q^2 w_2$, $q'^3 w_3$, $q'^3 w_5$.*
3. *If $R$ is a strictly ordered commutative ring and $q > 1$, then*

$$
C_{(1^5)} < C_{(2,1,1,1)} < C_{(2,2,1)} < C_{(3,1,1)} < C_{(3,2)} < C_{(4,1)} < C_{(5)},
$$

*with $C_{(1^5)} < 0 < C_{(3,1,1)}$.*

As a reading through [the Jucys–Murphy proposition](#prop:jucys-murphy-central-elements-qou), $C_\lambda$ is the value of the central element $\sum_{k=2}^{5}(J_k - 1) = P_1 - 5$ on the block $\lambda$ of $H_5(q)$ for generic $q$. Then one central element separates all seven blocks, increasing along the dominance order, which is total for $n = 5$. That identification is not part of the Lean statement, which works with the seven content sums directly.
