**Proof sketch.** The idea is that the descended part only sees level $n$, where the blow-ups have not yet happened, so it should only see the unknot core. Turning this into an equality of multiplicative integrals needs two inputs that are not proved here: (a) the multiplicative integral over $\Sigma$ factors over the pieces of $\Sigma = \Sigma_0 \cup \bigcup_i D_i$, and (b) the descended integrand $\hat{\tau}_n(\alpha)$ contributes trivially on each exceptional disc $D_i$. The argument below shows how the identity follows from them.

The projection $\hat{\tau}_n(\alpha)$ lies in $\mathcal{A}_{n+1}^{\mathrm{desc}} = \mathrm{im}\,\hat{\tau}_n$, which the ascent embedding $\ell_n$ identifies with the level-$n$ algebra ([descent involution](#def:descent-involution)). The exceptional discs $D_i$ are created by the blow-ups at level $n+1$, so a section pulled back from level $n$ has no component along them; this is the content of (b), and it is where an explicit description of $\ell_n$ near each $D_i$ is needed. With (a), the integral over $\Sigma$ is the ordered product of the integrals over $\Sigma_0$ and the $D_i$, and by (b) every factor from a $D_i$ is the identity, leaving $\mathrm{MI}\!\int_{\Sigma_0} \hat{\tau}_n(\alpha)$.

On $\Sigma_0$ the two integrands agree. The core $\varrho_0$ is an unknot, so the disc $\Sigma_0$ meets no blow-up centre, every section over it factors through level $n$, and $\hat{\tau}_n$ fixes it; hence $\hat{\tau}_n(\alpha) = \alpha$ on $\Sigma_0$. The nonabelian Stokes theorem \cite{yekutieli2015} applied to the disc $\Sigma_0$ with boundary $\varrho_0$ then gives

$$
  \mathrm{MI}\!\!\int_\Sigma \hat{\tau}_n(\alpha)
  \;=\;
  \mathrm{MI}\!\!\int_{\Sigma_0} \alpha
  \;=\;
  \mathrm{Hol}_{\nabla_A}\!\bigl(\varrho_0; \mathfrak{G}\bigr).
$$

The result is therefore conditional on (a) and (b). $\square$
