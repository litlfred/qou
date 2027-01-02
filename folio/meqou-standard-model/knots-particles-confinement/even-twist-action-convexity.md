*Let $R$ be a commutative ring, $q \in R$ a unit, $A$ an $R$-algebra, and $T \in A$ an element with $T^2 = (q - q^{-1})\,T + 1$. Let $\mathrm{tr} \colon A \to R$ be any $R$-linear map; the Markov trace and the [categorical action](#meqou-foundations:def:categorical-action) are examples. Put $f(k) = \mathrm{tr}(T^{2k})$, the trace of the even twist whose two-strand closure is the torus link $T(2,2k)$. Then:*

1. *$T^2$ satisfies $(T^2)^2 = (q^2 + q^{-2})\,T^2 - 1$.*
2. *$f(k+2) + f(k) = (q^2 + q^{-2})\, f(k+1)$ for every $k \ge 0$.*
3. *$f(k+2) + f(k) - 2f(k+1) = (q - q^{-1})^2 f(k+1)$.*
4. *For the electroweak genus window $k \in \{2, 3, 4\}$ of [the far-commuting minimality theorem](#thm:ew-triplet-far-commuting-minimal),*
$$
  f(2) + f(3) + f(4) - 3f(3) = (q - q^{-1})^2 f(3).
$$
5. *If $R = \mathbb{R}$, $q \ne \pm 1$ and $f(3) > 0$, then $3f(3) < f(2) + f(3) + f(4)$.*
6. *If $R = \mathbb{R}$, $q > q^{-1}$, $\mathrm{tr}(1) > 0$ and $\mathrm{tr}(T) > 0$, then $f(k) > 0$ and $f(k) < f(k+1)$ for every $k \ge 0$: the shortest even twist has the least trace.*
7. *Three positive genera $g_1 \le g_2 \le g_3 \le 3$ with $g_1 + g_2 + g_3 = 6$ are $(1,2,3)$ or $(2,2,2)$. Hence, under the hypotheses of item 5, among three carriers $T(2, 2g_i + 2)$ of positive genus at most $3$ with total genus $6 = -\chi(\Sigma_4)$, the electroweak triple $\{T(2,4), T(2,6), T(2,8)\}$ is the unique maximiser of the total trace.*
