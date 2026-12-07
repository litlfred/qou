**Proof sketch.** The identity is linearity of the trace once the transient part has been split into pieces sitting at the individual blow-up centres. That splitting is the whole content, and it is not proved here: it needs an explicit description of $\ker\hat{\tau}_n$ in terms of the centres $p_1, \ldots, p_N$. The [brane boundary](#def:brane-boundary) describes where the restriction $r_n$ has a kernel, but not how that kernel is distributed over the centres.

Granting the splitting, the argument is short. The transient component $\alpha - \hat{\tau}_n(\alpha)$ lies in $\mathcal{A}_{n+1}^{\mathrm{trans}} = \ker\hat{\tau}_n$ by the [eigenspace decomposition](#lem:topological-mass-cat-eigenspace). Suppose $\ker\hat{\tau}_n = \bigoplus_{i=1}^{N} K_i$ with $K_i$ the part localised at $p_i$, the kernel of $\mathfrak{d}_{n+1}$ restricted to $p_i$. Then $\alpha - \hat{\tau}_n(\alpha) = \sum_i x_i$ with unique $x_i \in K_i$, and $\mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)$ is by definition the trace of $x_i$. Since the trace is linear,

$$
  \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))
  \;=\;
  \sum_{i=1}^{N} \mathrm{tr}(x_i)
  \;=\;
  \sum_{i=1}^{N} \mathrm{tr}_{\mathrm{trans}}(\varrho, p_i).
$$

The sum must be direct for the $x_i$, and hence the local terms, to be well defined; it is the trace values that add, not their norms, so no bound on $\lVert \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha)) \rVert$ beyond the triangle inequality follows. $\square$
