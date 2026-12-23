*Let $H_n(R, q)$ be the Iwahori–Hecke algebra over a commutative ring $R$ with generators $\sigma_i$ satisfying $\sigma_i^2 = h\,\sigma_i + 1$, where $h = q - q^{-1}$. The assignment*

$$
  \#\colon \sigma_i \;\longmapsto\; -\sigma_i^{-1} \;=\; h - \sigma_i
$$

*extends to an algebra automorphism of $H_n(R, q)$, and $\# \circ \# = \mathrm{id}$.*

*Let $R$ be a field and $q \neq 0$ not a root of unity, and let $e_\lambda$, for $\lambda \vdash A_{\mathrm{magic}}$, be the [central primitive idempotents](#thm:explicit-central-idempotent-cross-checks) of $H_{A_{\mathrm{magic}}}(q)$. Then $\#(e_\lambda) = e_{\lambda^*}$, where $\lambda^*$ is the conjugate partition, and for*

$$
  \sigma_{\mathrm{shell}}
  \;=\;
  \sum_{\lambda\,\vdash\, A_{\mathrm{magic}}}
    x_\lambda \cdot e_\lambda
  \;\in\; H_{A_{\mathrm{magic}}}(q),
$$

*the **shell-operator self-duality constraint***

$$
  x_\lambda \;=\; x_{\lambda^*}
  \qquad\text{for all}\quad \lambda \vdash A_{\mathrm{magic}}
$$

*holds if and only if $\#(\sigma_{\mathrm{shell}}) = \sigma_{\mathrm{shell}}$.*
