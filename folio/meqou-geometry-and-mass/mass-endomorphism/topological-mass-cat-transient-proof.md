The identity is linearity of the trace once the transient part has been split into pieces sitting at the individual blow-up centres, and hypothesis (K) is exactly that splitting. The only point to check is that the pieces, and so the local contributions, are well defined.

The transient component $\alpha - \hat{\tau}_n(\alpha)$ lies in $\ker\hat{\tau}_n = \mathcal{A}_{n+1}^{\mathrm{trans}}$, because $\hat{\tau}_n$ is idempotent ([eigenspace decomposition](#lem:topological-mass-cat-eigenspace)). By (K) this kernel is the internal direct sum of the $K_i$, so $\alpha - \hat{\tau}_n(\alpha)$ can be written as $\sum_i x_i$ with $x_i \in K_i$, and the $x_i$ are unique: two such expressions differ by a sum $\sum_i y_i = 0$ with $y_i \in K_i$, and directness forces every $y_i = 0$. Hence each $\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i) = \mathrm{tr}(x_i)$ depends only on $\varrho$ and $p_i$.

The trace is linear, so applying it to $\alpha - \hat{\tau}_n(\alpha) = \sum_i x_i$ gives

$$
  \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))
  \;=\;
  \sum_{i=1}^{N} \mathrm{tr}(x_i)
  \;=\;
  \sum_{i=1}^{N} \mathrm{tr}_{\mathrm{trans}}(\varrho, p_i).
$$

It is the trace values that add, not their norms: the triangle inequality is the only bound on $\lVert \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha)) \rVert$ that follows. The [brane boundary](#meqou-foundations:def:brane-boundary) locates where the restriction has a kernel, but does not by itself give (K), which is why it is assumed. $\square$
