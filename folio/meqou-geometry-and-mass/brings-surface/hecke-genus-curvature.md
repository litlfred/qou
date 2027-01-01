Let $p = 2m + 1$ with $m \ge 0$, and let $a_p = \sum_k c_k u^k$, $u = s^2$, be the Hecke coefficient of $T_{2,p}$ ([Chebyshev degree = Seifert genus](#lem:chebyshev-degree-genus)). Call $k$ the *level* of the term $c_k u^k$. The top level is the Seifert genus $m = (p-1)/2$.

1. *Coefficients.* $c_k = \binom{m+k}{2k}$ for every $k$. In particular $c_m = 1$, and for $1 \le k \le m$ the integer $c_k$ equals $1$ only if $k = m$.

Let $M$ be a module of forms over a commutative ring $R$ with a unit $q$, as in [the components of $d_q^2$](#meqou-foundations:prop:categorical-dq-squared-curvature). For each $k$ let $\beta_k \in M$ be a form of weight $k$, that is, $\iota_\xi d\beta_k = k\,\beta_k$. Put $\alpha_p = \sum_k c_k\,\beta_k$.

2. *Curvature.* The horizontal component of $d_q^2\alpha_p$ is the sum over the levels $k \le m$ of the terms
$$
  \kappa_k(T_{2,p}) = q^{-1}(1 - q^{-1})\; k \binom{m+k}{2k}\; \omega_V \wedge \beta_k .
$$
3. *Non-vanishing.* If $1 - q$ and the integer $k\binom{m+k}{2k}$ act injectively on $M$ and $\omega_V \wedge \beta_k \ne 0$, then $\kappa_k(T_{2,p}) \ne 0$. It is not enough that $q \ne 1$: over $R = \mathbb{Z}/8$ with $q = 5$, $p = 11$ and $k = 5$, let $\beta$ be a form of weight $5$ with $\omega_V \wedge \beta$ of order $8$, and take $\beta_5 = 2\beta$. Then $\omega_V \wedge \beta_5 \ne 0$, but $\kappa_5(T_{2,11}) = 4 \cdot 2\,\omega_V \wedge \beta = 0$.

At level $5$, the first level above the genus $4$ of [Bring's surface](#meqou-foundations:def:brings-surface), the coefficient is $c_5 = \binom{m+5}{10}$. It is $0$ for $p \le 9$, it is $1$ for $p = 11$, and it is larger than $1$ for $p \ge 13$: for example, it is $11$ for $p = 13$. So the level-$5$ term carries the leading coefficient of $a_p$ only for $T_{2,11}$.
