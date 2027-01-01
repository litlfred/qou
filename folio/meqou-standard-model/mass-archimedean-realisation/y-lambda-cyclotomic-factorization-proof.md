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
$s_\lambda(1, Q) = s_\lambda(1, \check{q}^{4}) \in \mathbb{Z}[\check{q}]$.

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

This is the asserted form with $P_\lambda(\check{q}) = s_\lambda(1, \check{q}^{4}) \in \mathbb{Z}[\check{q}]$
and $D_n(\check{q}) = \Phi_8(\check{q})^{n}$, a pure product of cyclotomic
polynomials independent of $\lambda$. The argument holds for every $n$, in
particular for $n \in \{2, 3, 4\}$. Since
$s_\lambda(x_1, x_2) = (x_1 x_2)^{\lambda_2}\, h_{\lambda_1 - \lambda_2}(x_1, x_2)$
for $\ell(\lambda) \leq 2$, the numerator has degree $4\lambda_1$ in
$\check{q}$; it is not cyclotomic in general. $\square$
