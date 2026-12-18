The bound is the triangle inequality, applied once the mass has been split additively inside the ground ring. The work is to obtain that split in $R$, where it is an identity of ring elements, and to apply the norm only after the transcription $\varphi$, because $R$ itself has no norm.

Put $\alpha = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho$, read as an endomorphism of $A_{n+1}$. The :refterm[descent projection]{#descent-involution} $\hat{\tau}_n$ is an idempotent, so $\alpha$ is the sum of its descended part $\hat{\tau}_n(\alpha)$ and its transient part $\alpha - \hat{\tau}_n(\alpha)$, which lies in $\ker\hat{\tau}_n$. By hypothesis (K), as in ([transient terms localise to blow-ups](#lem:topological-mass-cat-transient)), the transient part is a sum $\sum_i x_i$ of components localised at the blow-up centres. Hence

$$
  \alpha = \hat{\tau}_n(\alpha) + \sum_{i=1}^{N} x_i .
$$

The categorical trace is $R$-linear, so it carries this sum to a sum of trace values. By hypothesis (T) the left side is the mass, and the summands are the descended and transient traces by their definition:

$$
  \mathfrak{m}(\varrho)
  = \mathrm{tr}(\alpha)
  = \mathrm{tr}_{\mathrm{desc}}(\varrho) + \sum_{i=1}^{N} \mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)
  \quad\text{in } R .
$$

This is an identity of ring elements and needs no order. The transcription $\varphi$ of hypothesis (N) is a ring homomorphism, so it is additive and carries the identity to the same identity in $K$. Now $K$ has a norm, and the triangle inequality for a finite sum gives

$$
  \bigl\lVert \varphi(\mathfrak{m}(\varrho)) \bigr\rVert
  \le
  \bigl\lVert \varphi(\mathrm{tr}_{\mathrm{desc}}(\varrho)) \bigr\rVert +
  \sum_{i=1}^{N} \bigl\lVert \varphi(\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)) \bigr\rVert .
$$

By ([the trace of the descended term](#lem:topological-mass-cat-descended)) the descended summand is the level-$n$ trace $\mathrm{tr}_n(\mathfrak{d}_{n+1}(\alpha))$; the bound does not use this identification.

Why only an inequality: orthogonality of the splitting with respect to the Frobenius norm would add squared norms, not norms, so it does not upgrade the bound to the equality of [the topological decomposition of mass](#conj:topological-mass). For $K = \mathbb{R}$ or $\mathbb{C}$, equality holds exactly when the transcribed summands lie on a common ray. $\square$
