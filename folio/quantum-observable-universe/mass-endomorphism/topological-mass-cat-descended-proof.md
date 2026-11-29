**Proof sketch.** The trace identity $\mathrm{tr}(\hat{\tau}_n(\alpha)) = \mathrm{tr}_n(\mathfrak{d}_{n+1}(\alpha))$ is proved below; the identification $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$ of the descended mass integrand with the mass integrand of the base-level cycle is not proved, and requires that the base-level descent $\varrho_0$ be defined so that compression by $r_n$, $\ell_n$ commutes with $(\int_A \otimes \mathrm{id}) \circ \Delta$.

By definition ([:refterm[descent]{#descent} involution](#def:descent-involution)), $\hat{\tau}_n(\alpha) = \ell_n \circ \mathfrak{d}_{n+1}(\alpha) \circ r_n$, where $\mathfrak{d}_{n+1}(\alpha) = r_n \circ \alpha \circ \ell_n$ and $r_n \circ \ell_n = \mathrm{id}_{A_n}$. Cyclicity of the categorical trace for the pair of morphisms $\ell_n \circ \mathfrak{d}_{n+1}(\alpha) \colon A_n \to A_{n+1}$ and $r_n \colon A_{n+1} \to A_n$ gives

$$
  \mathrm{tr}(\hat{\tau}_n(\alpha))
  =
  \mathrm{tr}_n\bigl(r_n \circ \ell_n \circ \mathfrak{d}_{n+1}(\alpha)\bigr)
  =
  \mathrm{tr}_n(\mathfrak{d}_{n+1}(\alpha)).
$$

If $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$, where $\alpha_0 = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho_0$ is the :refterm[mass integrand]{#mass-identity} of the base-level cycle, then $\lVert \mathrm{tr}(\hat{\tau}_n(\alpha)) \rVert = \lVert \mathrm{tr}_n(\alpha_0) \rVert = \mathfrak{m}(\varrho_0)$.
$\square$
