The idea is that the descended part only sees level $n$, where the blow-ups have not yet happened, so it only sees the unknot core. Hypotheses (a) and (b) strip the exceptional discs out of the integral; what remains is an integral over the disc $\Sigma_0$, which Stokes' theorem turns into a holonomy around its boundary.

First reduce from $\Sigma$ to $\Sigma_0$. By (a) the integral over $\Sigma$ is the ordered product of the integral over $\Sigma_0$ and the integrals over the $D_i$. By (b) each factor from a $D_i$ is the identity of the structure group, and the identity can be removed from an ordered product without regard to where it sits, so

$$
  \mathrm{MI}\!\!\int_\Sigma \hat{\tau}_n(\alpha)
  \;=\;
  \mathrm{MI}\!\!\int_{\Sigma_0} \hat{\tau}_n(\alpha).
$$

Hypothesis (b) is what the heuristic "a section pulled back from level $n$ has no component along a disc created at level $n+1$" asserts; the ascent embedding $\ell_n$ of the [descent projection](#meqou-foundations:def:descent-involution) identifies the descended part with level $n$, but a proof of (b) would need an explicit description of $\ell_n$ near each $D_i$.

Next, on $\Sigma_0$ the descended and full integrands agree. The [eigenspace decomposition](#lem:topological-mass-eigenspace-decomp) writes $\alpha$ as its descended part plus a transient part, and by (c) the transient part vanishes away from the blow-up centres. Each centre $p_i$ lies in its exceptional disc $D_i$ and, by the setup of the decomposition, not in $\Sigma_0$; so at every point of $\Sigma_0$ the transient part is zero, that is, $\hat{\tau}_n(\alpha) = \alpha$ there. Pointwise agreement on $\Sigma_0$ is enough because the multiplicative integral is local (e): it follows that $\mathrm{MI}\!\int_{\Sigma_0} \hat{\tau}_n(\alpha) = \mathrm{MI}\!\int_{\Sigma_0} \alpha$.

Finally, $\Sigma_0$ is a disc with boundary $\varrho_0$, and by (d) the integrand $\alpha$ on $\Sigma_0$ is the curvature of $\nabla_A$, so the nonabelian Stokes theorem \cite{yekutieli2015} equates its multiplicative integral over the disc with the holonomy of $\nabla_A$ around the boundary. Combining the three steps,

$$
  \mathrm{MI}\!\!\int_\Sigma \hat{\tau}_n(\alpha)
  \;=\;
  \mathrm{MI}\!\!\int_{\Sigma_0} \alpha
  \;=\;
  \mathrm{Hol}_{\nabla_A}\!\bigl(\varrho_0; \mathfrak{G}\bigr).
$$

$\square$
