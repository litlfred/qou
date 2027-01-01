Let $\mathrm{tr}_M$ be the [Markov trace](#meqou-foundations:thm:markov-trace-ring-level) on $H_n(R, q)$ over a commutative ring $R$, and let $\pi \colon H_n(R, q) \to A$ be a surjective algebra map such that $\mathrm{tr}_M$ factors through a linear form $\int_A \colon A \to R$. The case in view is the quotient by the radical of the trace pairing ([single-level categorical mass](#meqou-geometry-and-mass:prop:categorical-mass-markov)), on which the induced pairing $(x, y) \mapsto \int_A xy$ has trivial radical. Let $\Delta \colon A \to A \otimes A$ be a map of right $A$-modules, put $\Psi = (\int_A \otimes \mathrm{id}) \circ \Delta$, and let $\varrho_\beta = \pi(\beta)$ be the cycle of a braid $\beta \in B_n$. Its [mass](#meqou-geometry-and-mass:def:mass-identity) is $\mathfrak{m}(\varrho_\beta) = \int_A \Psi(\varrho_\beta) \in R$.

1. *There is $u \in H_n(R, q)$ with $\pi(u) = \Psi(1)$, and $\Phi_{\mathrm{mass}}(\beta) = u\,\beta$ is a [Hecke mass element](#def:hecke-mass-element) of $\varrho_\beta$: its image in $A$ is the mass integrand $\Psi(\varrho_\beta)$. For every such $u$*
$$
  \mathfrak{m}(\varrho_\beta) \;=\; \mathrm{tr}_M\bigl(\Phi_{\mathrm{mass}}(\beta)\bigr) \quad \text{in } R .
$$
2. *If $\Phi_{\mathrm{mass}}(\beta) = \Phi^{\mathrm{desc}}(\beta) + \sum_{i=1}^{N} \Phi^{\mathrm{trans}}_i(\beta)$ in $H_n(R, q)$, then*
$$
  \mathfrak{m}(\varrho_\beta) \;=\; \mathrm{tr}_M\bigl(\Phi^{\mathrm{desc}}(\beta)\bigr) + \sum_{i=1}^{N} \mathrm{tr}_M\bigl(\Phi^{\mathrm{trans}}_i(\beta)\bigr) .
$$
3. *If $\int_A$ is the counit of $\Delta$, then $\mathfrak{m}(\varrho_\beta) = \mathrm{tr}_M(\beta)$. Such a $\Delta$ exists when $A$ has finite families $(b_i)$, $(b_i')$ with $\sum_i \int_A(b_i)\, b_i' = 1$, for instance from a coevaluation tensor $\sum_i b_i \otimes b_i'$ of a nondegenerate Frobenius form.*

The equalities hold in $R$. No absolute value and no norm is taken, and none is needed: a comparison with a measured value applies them [after the mass is computed](#meqou-geometry-and-mass:def:mass-identity). In particular item 2 is a splitting of the value. It does not split an absolute value. On a level of the brane tower where some transient cycle has nonzero mass, [the traces of left multiplication do not determine the mass](#meqou-geometry-and-mass:prop:topological-mass).
