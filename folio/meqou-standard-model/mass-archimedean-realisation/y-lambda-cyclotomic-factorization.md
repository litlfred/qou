Let $R$ be a commutative ring, $\check{q} \in R$ and $q = \check{q}^2$, such that $q$ and $1 - q^m$ are units for every $m \ne 0$. (In a field: $q \ne 0$ is not a root of unity.) Let $\sigma_i$ be the symmetric Hecke generators with Markov parameter $z = q^{3}/(q^{2}+1) = \check{q}^{6}/(\check{q}^{4}+1)$, and let $y_\lambda$ be the [Jones–Markov coefficients](#meqou-foundations:prop:wenzl-markov-trace-weights). Then for every $n \ge 1$ and every $\lambda \vdash n$:

$$
  y_\lambda \;=\; \frac{P_\lambda(\check{q})}{\Phi_8(\check{q})^{n}}, \qquad \Phi_8 = X^4 + 1, \qquad P_\lambda \in \mathbb{Z}[X].
$$

1. If $\lambda = (\lambda_1, \lambda_2)$ has at most two rows, then
$$
  P_\lambda \;=\; X^{4\lambda_2}\bigl(1 + X^4 + \cdots + X^{4(\lambda_1 - \lambda_2)}\bigr) \;=\; X^{4\lambda_2} \prod_{\substack{e \,\mid\, \lambda_1 - \lambda_2 + 1 \\ e \ne 1}} \Phi_e(X^4).
$$
2. If $\lambda$ has three or more rows, then $P_\lambda = 0$.
3. The $y_\lambda$ are the weights of the Markov trace with parameter $z$: $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda\,\chi_\lambda$ on $H_n(R, q)$, with $\chi_\lambda$ the character of the block $\lambda$.

So in this form the denominator depends only on $n$, and the numerator is a power of $X$ times cyclotomic polynomials at $X^4$.
