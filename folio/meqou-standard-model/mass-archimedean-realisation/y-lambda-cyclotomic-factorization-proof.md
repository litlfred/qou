At this Markov parameter the Wenzl bridge evaluates Schur functions in only two variables, $1$ and $Q$. The numerator is then a Schur polynomial with integer coefficients, and the denominator, a sum of Schur functions weighted by their dimensions, collapses by the Frobenius expansion to a power of $1 + Q$, which is the cyclotomic polynomial $\Phi_8$ in $\check q$.

By the [Wenzl bridge](#meqou-foundations:prop:wenzl-markov-trace-weights),

$$
  y_\lambda \;=\; \frac{s_\lambda(1, Q, \ldots, Q^{r-1})}
                       {\sum_{\mu \vdash n} d_\mu\, s_\mu(1, Q, \ldots, Q^{r-1})},
  \qquad Q = q^2,
$$

where $r$ solves $qz = Q^r(1 - Q)/(1 - Q^r)$. With $z = q^3/(q^2+1)$
one has $qz = q^4/(q^2+1) = Q^2/(1 + Q)$, and $r = 2$ solves the
equation, since $Q^2(1 - Q)/(1 - Q^2) = Q^2/(1 + Q)$. The
specialisation $(1, Q, \ldots, Q^{r-1})$ is therefore the two-variable one, $(x_1, x_2) = (1, Q)$.

**Numerator.** The Schur polynomial $s_\lambda(x_1, x_2)$ has integer
coefficients and vanishes when $\ell(\lambda) \geq 3$. Hence
$s_\lambda(1, Q) = s_\lambda(1, \check{q}^{4})$ is an integer polynomial in $\check{q}$.

**Denominator.** By the Frobenius expansion
$p_1^n = \sum_{\mu \vdash n} d_\mu\, s_\mu$ of the power sum
$p_1 = x_1 + x_2$, and the vanishing of $s_\mu(x_1, x_2)$ for
$\ell(\mu) \geq 3$,

$$
  \sum_{\mu \vdash n} d_\mu\, s_\mu(1, Q) \;=\; (1 + Q)^n
  \;=\; (1 + \check{q}^{4})^n \;=\; \Phi_8(\check{q})^n .
$$

Hence

$$
  y_\lambda(\check{q}) \;=\; \frac{s_\lambda(1, \check{q}^{4})}{\Phi_8(\check{q})^{n}} .
$$

This is the asserted form with $P_\lambda = s_\lambda(1, X^{4}) \in \mathbb{Z}[X]$. For $\ell(\lambda) \leq 2$ we have
$s_\lambda(x_1, x_2) = (x_1 x_2)^{\lambda_2}\, h_{\lambda_1 - \lambda_2}(x_1, x_2)$, with $h_k$ the sum of all monomials of degree $k$. So the numerator is $X^{4\lambda_2}(1 + X^4 + \cdots + X^{4(\lambda_1 - \lambda_2)})$.

**Cyclotomic numerator.** With $Y = X^4$ and $m = \lambda_1 - \lambda_2 + 1$, the sum in the bracket is $(Y^m - 1)/(Y - 1)$. Since $Y^m - 1 = \prod_{e \mid m} \Phi_e(Y)$ and $\Phi_1 = Y - 1$, it is the product of the $\Phi_e(X^4)$ over the divisors $e \ne 1$ of $m$.

**Weights.** The combination $\sum_\lambda y_\lambda \chi_\lambda$ is a trace, has the value $1$ at $1$, and has the Markov property with parameter $z$. On the tower of Hecke algebras there is only one such functional, so it is $\mathrm{tr}_M$. $\square$
