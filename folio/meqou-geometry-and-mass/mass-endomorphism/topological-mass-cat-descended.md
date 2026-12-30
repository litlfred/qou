*Let $R$ be a commutative ring and $A_n$, $A_{n+1}$ finite free $R$-modules with ascent $\ell_n \colon A_n \to A_{n+1}$ and retraction $r_n \colon A_{n+1} \to A_n$ satisfying $r_n \circ \ell_n = \mathrm{id}_{A_n}$. Let $\alpha = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho$ be the categorical :refterm[mass integrand]{#mass-identity} of a closed cycle $\varrho$ at level $n+1$, read as an endomorphism of $A_{n+1}$. Put $\mathfrak{d}_{n+1}(\alpha) = r_n \circ \alpha \circ \ell_n$ and $\hat{\tau}_n(\alpha) = \ell_n \circ \mathfrak{d}_{n+1}(\alpha) \circ r_n$ ([descent projection](#meqou-foundations:def:descent-involution)). Then*

$$
  \mathrm{tr}\bigl(\hat{\tau}_n(\alpha)\bigr)
  =
  \mathrm{tr}_n\bigl(\mathfrak{d}_{n+1}(\alpha)\bigr).
$$

*If moreover the levels are cut at first order, so that both carry a Frobenius form, and*

- *(D) the descended integrand is the mass integrand $\alpha_0 = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho_0$ of the base-level :refterm[descent]{#meqou-foundations:descent} $\varrho_0$, that is $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$,*

*then $\mathrm{tr}(\hat{\tau}_n(\alpha)) = \mathrm{tr}_n(\alpha_0)$.*
