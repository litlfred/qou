Let $R$ be a commutative ring and $\mathcal{A}$ an $R$-algebra, such as $\mathrm{End}_{\mathbf{C}}(A)$ over $R = \mathrm{End}_{\mathbf{C}}(\emptystrand)$. Suppose the $q$-Laplacian has a finite isotypic decomposition

$$
  \widehat{\Delta_q} = \sum_{j} \lambda_j\, \pi_j , \qquad \lambda_j \in R,
$$

where the $\pi_j \in \mathcal{A}$ are orthogonal idempotents, $\pi_i \pi_j = \delta_{ij}\, \pi_i$, summing to $1$. Let $s \in R$ lie outside the spectrum, in the sense that every $s + \lambda_j$ is a unit of $R$. Then $s + \widehat{\Delta_q}$ has a two-sided inverse in $\mathcal{A}$, so the [$q$-resolvent](#def:q-resolvent) $R_q(s) = (s + \widehat{\Delta_q})^{-1}$ exists as an element of $\mathcal{A}$.

**Remark.** The following is not part of the proved statement. When the [categorical Laplace transform](#prop:categorical-laplace-exists) of $\exp(-t\widehat{\Delta_q})$ is defined at $s$, it gives the same inverse, summand by summand, through $\int_0^\infty e^{-(s + \lambda)t}\, dt = (s + \lambda)^{-1}$; this requires an analytic setting in which the integral converges, and an infinite isotypic decomposition requires a completion of $\mathcal{A}$ in which the sum below converges.
