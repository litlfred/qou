The point is that the descent projection only conjugates by the pair $\ell_n$, $r_n$, and a trace cannot see such a conjugation once $r_n \circ \ell_n$ is the identity.

By definition ([descent projection](#def:descent-involution)), $\hat{\tau}_n(\alpha) = \ell_n \circ \mathfrak{d}_{n+1}(\alpha) \circ r_n$, where $\mathfrak{d}_{n+1}(\alpha) = r_n \circ \alpha \circ \ell_n$ and $r_n \circ \ell_n = \mathrm{id}_{A_n}$. Cyclicity of the categorical trace for the pair of morphisms $\ell_n \circ \mathfrak{d}_{n+1}(\alpha) \colon A_n \to A_{n+1}$ and $r_n \colon A_{n+1} \to A_n$ gives

$$
  \mathrm{tr}(\hat{\tau}_n(\alpha))
  =
  \mathrm{tr}_n\bigl(r_n \circ \ell_n \circ \mathfrak{d}_{n+1}(\alpha)\bigr)
  =
  \mathrm{tr}_n(\mathfrak{d}_{n+1}(\alpha)).
$$

If $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$, substituting into the right-hand side gives $\mathrm{tr}(\hat{\tau}_n(\alpha)) = \mathrm{tr}_n(\alpha_0)$.
$\square$
