Let $\mathfrak{S}_q$ be the :refterm[categorical action]{#categorical-action}.

1. **Vary $\int_A$ (gravity reading, named choice N28).** $\delta\mathfrak{S}_q / \delta\!\int_A = 0$ yields the *categorical Einstein equation*
   $$
     R_{\int} - \tfrac{1}{2}\mathrm{tr}(R_{\int})\mathrm{id}_A =  T_q[\nabla, \psi],
   $$
   where $T_q$ is the stress-energy endomorphism constructed from the gauge and matter terms.

2. **Vary $\nabla$ (gauge reading).** Assume that $\int_A \circ \mathrm{tr}_A$ vanishes on covariantly exact forms (the Stokes property). For the action extended by the term $\int_A \circ \mathrm{tr}_A(F_\nabla \wedge_q \star_q F_\nabla)$, $\delta\mathfrak{S}_q / \delta\nabla = 0$ yields the *categorical Yang--Mills equation*
   $$
     d_\nabla \star_q F_\nabla =  \star_q J_\psi,
   $$
   an equation between $\mathrm{End}(A)$-valued $(n-1)$-forms, where $d_\nabla$ is the covariant exterior derivative and the matter current $J_\psi \in \Omega^1(A)$ is defined by $\delta_\nabla \int_A(\psi^* \cdot D_\nabla\psi) = \int_A \mathrm{tr}_A(\delta\nabla \wedge \star_q J_\psi)$.

**What is known.** For item 1, varying in $\int_A$ alone gives an equation $R_{\int} + c\,\mathrm{tr}(R_{\int})\,\mathrm{id}_A = T_q$ with $c$ undetermined, because $T_q$ is not yet defined as a variation of the gauge and matter terms. The coefficient $c = -\tfrac12$ is derived, given that the gravity term is the Palatini four-form (named choice N28), by [the trace-reversal contraction](#prop:palatini-trace-reversal), but that computation varies the frame rather than $\int_A$. For item 2, the [canonical action](#prop:qou-canonical-action) has no term quadratic in $F_\nabla$ at order two; the first such term is in $\mathrm{tr}(\mathcal{D}_\nabla^{4})$, which is why the item refers to the extended action. The abelian finite case, where the Stokes property is the adjointness of a coboundary and its transpose, is proved in [the variational equations](#prop:variational-equations), as is the transport equation. For $q \neq 1$ a correction of degree $n-1$ could arise from the failure of $\wedge_q$ to be graded commutative; whether it does is open, because $\wedge_q$ is not defined in this setting.
