The descent projection compresses $\alpha$ to level $n$ and then re-embeds it, and a trace does not see the re-embedding, because the embedding is followed by its own retraction inside the trace.

By definition ([descent projection](#def:descent-involution)), $\hat{\tau}_n(\alpha) = \ell_n \circ \mathfrak{d}_{n+1}(\alpha) \circ r_n$, where $\mathfrak{d}_{n+1}(\alpha) = r_n \circ \alpha \circ \ell_n$ and $r_n \circ \ell_n = \mathrm{id}_{A_n}$. Cyclicity of the trace for the pair of morphisms $\ell_n \circ \mathfrak{d}_{n+1}(\alpha) \colon A_n \to A_{n+1}$ and $r_n \colon A_{n+1} \to A_n$ moves $r_n$ to the front:

$$
  \mathrm{tr}(\hat{\tau}_n(\alpha))
  =
  \mathrm{tr}_n\bigl(r_n \circ \ell_n \circ \mathfrak{d}_{n+1}(\alpha)\bigr)
  =
  \mathrm{tr}_n(\mathfrak{d}_{n+1}(\alpha)).
$$

The hypothesis $\mathfrak{d}_{n+1}(\alpha) = \alpha_0$ turns the right-hand side into $\mathrm{tr}_n(\alpha_0)$. $\square$

