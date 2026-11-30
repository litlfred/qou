Let $R$ be a commutative ring and $q \in R^\times$, and let $V = \sigma_1\sigma_2^{-1}$ act on the two-dimensional block of the Hecke algebra on three strands. Its trace is
$$
t = \operatorname{tr} V = -(1 + h^{2}) = -q^{-2}\,\Phi_{12}(q), \qquad \Phi_{12}(q) = q^{4} - q^{2} + 1,
$$
the twelfth cyclotomic polynomial, and $\det V = 1$. Take the eigenvalue $\lambda$ of $V$ as a generator: $L = R[\lambda]/(\lambda^{2} - t\lambda + 1)$, a monic quadratic extension, so no field is needed.

1. $\mu = t - \lambda$ satisfies $\lambda\mu = 1$, and $h_\lambda = \lambda - \mu$ satisfies $h_\lambda^{2} = t^{2} - 4 \in R$, the analogue of $h^{2}$.
2. The $\lambda$-integers $[n]_\lambda$, defined by $[0] = 0$, $[1] = 1$ and $[n+2] = t[n+1] - [n]$, are integer polynomials in $t$ (hence in $h^{2}$), and $h_\lambda [n]_\lambda = \lambda^{n} - \mu^{n}$.
3. The balanced $\lambda$-integers are $q$-integers at $q = \lambda^{2}$: $\lambda^{n}[n+1]_\lambda = 1 + \lambda^{2} + \dots + \lambda^{2n}$. So the $\lambda$-divided powers $x^{n}/[n]_\lambda!$ are a $q$-divided-power family at $\lambda^{2}$, with product law given by Gaussian binomials and no division by $[n]_\lambda!$. At $t = 2$ ($\lambda = 1$), $[n]_\lambda = n$, and the family is the classical divided-power ring.
4. Kenyon's isoradial weight is the Cayley transform of $\lambda^{2}$. In cleared form, $t(\lambda^{2} - 1) = h_\lambda(\lambda^{2} + 1)$ holds in $L$. Solving for $i\tan\theta = (\lambda^{2}-1)/(\lambda^{2}+1) = h_\lambda/t$ divides by $t$, and so costs exactly the inverse of $\Phi_{12}(q)$, which is not a unit of the ground ring of [the normalisation remark](#rem:base-ring-normalisation-constraint).
