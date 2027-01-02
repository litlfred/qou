Let $q > 0$ be real, let $e_\lambda$, $\lambda \vdash n$, be the central idempotents of the Wedderburn blocks of $H_n(q)$ over $\mathbb{R}$, so that $e_\lambda e_\nu = \delta_{\lambda\nu}\, e_\lambda$ and $\sum_\lambda e_\lambda = 1$, and let $\Delta = \sum_\lambda \mu_\lambda(q)\, e_\lambda$ be the element that acts on the block of $\lambda$ by its [content-Casimir eigenvalue](#prop:q-heat-kernel-peter-weyl) $\mu_\lambda(q)$. For every $u_0 \in H_n(q)$ the equation
$$
  \partial_t u = -\Delta\, u, \qquad u(0) = u_0,
$$
has exactly one solution $u \colon \mathbb{R} \to H_n(q)$, namely
$$
  u(t) = \sum_{\lambda \vdash n} e^{-\mu_\lambda(q)\,t}\; e_\lambda\, u_0 .
$$

The sum is finite. No factor $d_\lambda(q)$ stands in front of the projections: if weights $d_\lambda$ satisfy $\sum_\lambda d_\lambda e_\lambda = 1$, as the initial value asks, then $d_\lambda e_\lambda = e_\lambda$ for every $\lambda$.
