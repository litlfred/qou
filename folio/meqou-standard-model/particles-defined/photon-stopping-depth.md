*Let $n \ge 1$, let $R$ be a nontrivial commutative ring and $q \in R$ a unit, and let $F_1 \subseteq H_n(q)$ be the span of $1$, the $\sigma_i$ and the vertices $\sigma_i\sigma_{i+1}^{-1}$, as in [the staircase upper bound](#prop:photon-stopping-depth-upper-bound). Let $T_w$, $w \in S_n$, be the standard Coxeter-word generators of $H_n(q)$. Write $w$ as the sequence $w(1), \dots, w(n)$. For a value $v$ let $r_v(w)$ be the number of values larger than $v$ that stand before $v$, and put*

$$
  \beta(w) \;=\; \sum_{v=1}^{n} \left\lceil \frac{r_v(w)}{2} \right\rceil .
$$

1. *For every $k \ge 0$, the elements $T_w$ with $\beta(w) \le k$ freely generate $F_1^k$.*
2. *$\beta(w) \le \lfloor n^2/4 \rfloor$ for every $w$, with equality at the reversal. So the :refterm[photon]{#photon} stopping depth, the least $k$ with $F_1^k = H_n(q)$, is*

$$
  L(n) \;=\; \left\lfloor \frac{n^2}{4} \right\rfloor .
$$

As the proof shows, $\beta(w)$ is the least number of photon terms $s_i$ or $s_is_{i+1}$ whose product is $w$. It refines the length: $\ell(w) = \sum_v r_v(w)$, and a photon moves one value past at most two others, so each value costs half its inversions, rounded up. The rounding is where the $\lceil n(n-1)/4\rceil$ of [the length bound](#prop:photon-filtration-depth-bounds) falls short.
