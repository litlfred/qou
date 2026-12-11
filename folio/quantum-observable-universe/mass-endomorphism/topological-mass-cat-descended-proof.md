The descended term lives at level $n+1$ but is built from level $n$ data, and the trace cannot tell the difference: moving the outer factor $r_n$ of $\hat{\tau}_n(\alpha)$ round to the front collapses $r_n \circ \ell_n$ to the identity.

By definition $\hat{\tau}_n(\alpha) = (\ell_n \circ \mathfrak{d}_{n+1}(\alpha)) \circ r_n$, a composite of $\ell_n \circ \mathfrak{d}_{n+1}(\alpha) \colon A_n \to A_{n+1}$ and $r_n \colon A_{n+1} \to A_n$. For linear maps $f \colon M \to N$ and $g \colon N \to M$ between finite free modules, $\mathrm{tr}_N(f \circ g) = \mathrm{tr}_M(g \circ f)$. With $f = \ell_n \circ \mathfrak{d}_{n+1}(\alpha)$ and $g = r_n$ this gives

$$
  \mathrm{tr}_{n+1}(\hat{\tau}_n(\alpha))
  =
  \mathrm{tr}_n\bigl(r_n \circ \ell_n \circ \mathfrak{d}_{n+1}(\alpha)\bigr)
  =
  \mathrm{tr}_n(\mathfrak{d}_{n+1}(\alpha)),
$$

where the last step is $r_n \circ \ell_n = \mathrm{id}_{A_n}$. Both sides are elements of the ground ring $R$; no norm is taken. If $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$, substituting gives $\mathrm{tr}_{n+1}(\hat{\tau}_n(\alpha)) = \mathrm{tr}_n(\alpha_0)$.

The trace $\mathrm{tr}_n(\alpha_0)$ is not the mass $\mathfrak{m}(\varrho_0)$. By [the mass identity](#def:mass-identity), $\mathfrak{m}(\varrho_0) = \int_A (u \cdot \varrho_0)$ takes no trace, while the trace of left multiplication by $u \cdot \varrho_0$ is $\int_A (u \cdot \varrho_0 \cdot c)$ with $c$ the Casimir element of the self-duality. $\square$
