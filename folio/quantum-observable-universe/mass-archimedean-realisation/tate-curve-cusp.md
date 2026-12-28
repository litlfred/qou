Let $\sigma_k(n) = \sum_{d \mid n} d^k$ and define, over the power-series ring $\mathbb{Z}[[q]]$,

$$
a_4 = -5 \sum_{n \ge 1} \sigma_3(n) q^n, \qquad
a_6 = -\sum_{n \ge 1} \frac{5\sigma_3(n) + 7\sigma_5(n)}{12}\, q^n,
\qquad E_q : y^2 + xy = x^3 + a_4 x + a_6 .
$$

Then:

1. $12 \mid 5d^3 + 7d^5$ for every integer $d$, so $a_6$ has integer coefficients;
2. $c_4(E_q) = 1 + 240 \sum \sigma_3(n) q^n = E_4$ and $c_6(E_q) = -(1 - 504 \sum \sigma_5(n) q^n) = -E_6$;
3. the discriminant has $q^0$ coefficient $0$ and $q^1$ coefficient $1$, so $\Delta(E_q)$ is $q$ times a unit of $\mathbb{Z}[[q]]$;
4. at $q = 0$ the curve is the nodal cubic $y^2 + xy = x^3$, with $\Delta = 0$;
5. over any commutative ring, for $t$ with $1 - t$ a unit, the point $x = t/(1-t)^2$, $y = t^2/(1-t)^3$ lies on the nodal cubic, and the invariant differential $dx/(2y + x)$ pulls back to $dt/t$, the invariant differential of the multiplicative group.
