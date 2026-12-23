*Let $H_n(R, q)$ be the Iwahori–Hecke algebra over a commutative ring $R$ with generators $\sigma_i$ satisfying $\sigma_i^2 = h\,\sigma_i + 1$, where $h = q - q^{-1}$. The assignment*

$$
  \#\colon \sigma_i \;\longmapsto\; -\sigma_i^{-1} \;=\; h - \sigma_i
$$

*extends to an algebra automorphism of $H_n(R, q)$, and $\# \circ \# = \mathrm{id}$.*

*Let the quantum integers $[1]_q, \dots, [A_{\mathrm{magic}}]_q$ be units of $R$. Then $H_{A_{\mathrm{magic}}}(q)$ [is the product of its blocks](#prop:hecke-separable-quantum-integers), one block for each $\lambda \vdash A_{\mathrm{magic}}$, on which the Jucys–Murphy elements act by the contents of the tableaux of shape $\lambda$. Let $e_\lambda$ be the idempotent of the block $\lambda$. Then $\#(e_\lambda) = e_{\lambda^*}$, where $\lambda^*$ is the conjugate partition, and for*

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

The hypothesis allows $q = 1$ when $A_{\mathrm{magic}}!$ is a unit, and roots of unity of large enough order. When $R$ is a field and $q$ is not a root of unity it always holds, and the $e_\lambda$ are the [central primitive idempotents](#thm:explicit-central-idempotent-cross-checks) given by the Jucys–Murphy formula.
