*Let $(n)_q = \sum_{k=0}^{n-1} q^{2k}$, so that $(n)_q = q^{n-1}[n]_q$ when $q$ is invertible.*

1. *Let $R$ be a commutative ring and $\zeta \in R$ with $\zeta^{2N} = 1$, and suppose $\zeta^2 - 1$ is not a zero divisor. Then $(N)_\zeta = 0$.*
2. *Let $R$ be a strictly ordered commutative ring and $q > 1$. Then $(n)_q \geq n$ for all $n \geq 0$, and $0 < (n)_q < (n + 1)_q$ for all $n \geq 1$. In particular $(n)_q \neq 0$ for all $n \geq 1$.*
3. *In any commutative ring, $\prod_{c=0}^{r-1}(q^{2N} - q^{2c}) = 0$ for all $r > N$ and all $q$.*
4. *Let $R$ be strictly ordered, $q > 1$ and $qq^{-1} = 1$. Then $q^{-S} > 0$ for all $S \geq 0$, $q^{-S_2} < q^{-S_1}$ for $S_1 < S_2$, and*

$$
  (1 - q^{-1})\sum_{k=0}^{M-1} q^{-(S + k)} = q^{-S}\,(1 - q^{-M}) < q^{-S}.
$$

Item 1 is the zero that cuts a representation category down to finitely many simple objects at a root of unity. Item 2 says that this zero is absent at real $q > 1$, which is the algebraic reason behind [the remark on state sums](#rem:tv-rt-string-net-root-of-unity-only). Two other effects are present at real $q > 1$. The product in item 3, which removes Young diagrams with more than $N$ rows, vanishes for every $q$. The weights in item 4, with $S$ read as an action, decrease strictly as $S$ grows (to $0$ when $q$ is real), but none is zero.

> **Scope.** A sharp cutoff on states of large action therefore needs an ingredient beyond these identities. The Lean development records such a mechanism as a named premise, with no instance.
