*Let $\varrho$ be a closed cycle at level $n+1$ with categorical :refterm[mass integrand]{#mass-identity} $\alpha = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho$, and let $\varrho_0$ be its base-level :refterm[descent]{#descent}, with mass integrand $\alpha_0 = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho_0$. Then the descent of $\alpha$ is $\alpha_0$:*

$$
  \mathfrak{d}_{n+1}(\alpha) = r_n \circ \alpha \circ \ell_n = \alpha_0 ,
$$

*so that, by [the trace of the descended term](#lem:topological-mass-cat-descended), $\mathrm{tr}_{n+1}(\hat{\tau}_n(\alpha)) = \mathrm{tr}_n(\alpha_0)$.*

This needs the base-level descent $\varrho_0$ to be defined so that compression by $r_n$ and $\ell_n$ commutes with $(\int_A \otimes \mathrm{id}) \circ \Delta$. Even then, $\mathrm{tr}_n(\alpha_0)$ is the trace $\int_A (u \cdot \varrho_0 \cdot c)$ of [the mass identity](#def:mass-identity), not the mass $\mathfrak{m}(\varrho_0) = \int_A (u \cdot \varrho_0)$.
