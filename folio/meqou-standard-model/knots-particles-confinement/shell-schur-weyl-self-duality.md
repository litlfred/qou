*Let $H_n(R, q)$ be the Iwahori–Hecke algebra over a commutative ring $R$ with generators $\sigma_i$ satisfying $\sigma_i^2 = h\,\sigma_i + 1$, where $h = q - q^{-1}$. The assignment*

$$
  \#\colon \sigma_i \;\longmapsto\; -\sigma_i^{-1} \;=\; h - \sigma_i
$$

*extends to an algebra automorphism of $H_n(R, q)$, and $\# \circ \# = \mathrm{id}$.*

*Put $n = A_{\mathrm{magic}}$ and suppose that $R \neq 0$, that $q$ is a unit, and that $1 + q^2 + \cdots + q^{2(k-1)}$ is a unit of $R$ for $2 \leq k \leq n$. Then $H_n(R, q)$ is the product of the endomorphism algebras of the seminormal modules $V_\lambda$, $\lambda \vdash n$ ([the semisimplicity criterion](#meqou-foundations:prop:hecke-semisimple-criterion), (ii)). Let $e_\lambda$ be the central idempotent that acts as $1$ on $V_\lambda$ and as $0$ on the other blocks. Over a field, for $q$ not a root of unity, the hypothesis holds and the $e_\lambda$ are the [explicit central idempotents](#meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks). Then $\#(e_\lambda) = e_{\lambda^*}$, where $\lambda^*$ is the conjugate partition, and for*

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
