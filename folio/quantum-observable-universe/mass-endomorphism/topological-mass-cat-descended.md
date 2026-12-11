*Let $\ell_n \colon A_n \to A_{n+1}$ be the ascent embedding and $r_n \colon A_{n+1} \to A_n$ a retraction, $r_n \circ \ell_n = \mathrm{id}_{A_n}$, with $A_n$ and $A_{n+1}$ finite free over the ground ring $R$. For an endomorphism $\alpha$ of $A_{n+1}$, such as the categorical :refterm[mass integrand]{#mass-identity} $\alpha = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho$ of a closed cycle $\varrho$ read through left multiplication, put $\mathfrak{d}_{n+1}(\alpha) = r_n \circ \alpha \circ \ell_n$ and $\hat{\tau}_n(\alpha) = \ell_n \circ \mathfrak{d}_{n+1}(\alpha) \circ r_n$ ([descent projection](#def:descent-involution)). Then, as elements of $R$,*

$$
  \mathrm{tr}_{n+1}\bigl(\hat{\tau}_n(\alpha)\bigr)
  =
  \mathrm{tr}_n\bigl(\mathfrak{d}_{n+1}(\alpha)\bigr).
$$

*If moreover $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$ for an endomorphism $\alpha_0$ of $A_n$, then $\mathrm{tr}_{n+1}(\hat{\tau}_n(\alpha)) = \mathrm{tr}_n(\alpha_0)$. Whether the descended integrand is the mass integrand of the base-level descent $\varrho_0$ is [a conjecture](#conj:topological-mass-cat-descended-base).*
