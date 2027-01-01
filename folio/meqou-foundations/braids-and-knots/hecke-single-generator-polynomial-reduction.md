*Let $R$ be a commutative ring, $A$ an associative $R$-algebra, and $\sigma \in A$ an element satisfying the Hecke quadratic relation $\sigma^2 = h\,\sigma + 1$ for some $h \in R$ (such as a Hecke generator $\sigma_i$ with $h = q - q^{-1}$). For any finite list of scalars $d_1, \dots, d_r \in R$, the product collapses to an $R$-linear combination of $\sigma$ and $1$,*

$$
  \prod_{j=1}^{r} (\sigma + d_j\,1) = \alpha\,\sigma + \beta\,1,
$$

*where $(\alpha, \beta) \in R \times R$ is computed by the division-free recursion*

$$
  (\alpha, \beta)_{\varnothing} = (0, 1),
  \qquad
  (\alpha, \beta)_{d :: \mathrm{ds}} = \bigl(\alpha'(h + d) + \beta',\; \alpha' + \beta' d\bigr),
$$

*with $(\alpha', \beta')$ the pair for the tail $\mathrm{ds}$.*
