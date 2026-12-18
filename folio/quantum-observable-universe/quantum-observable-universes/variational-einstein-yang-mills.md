*Let $\mathfrak{S}_q$ be the :refterm[categorical action]{#categorical-action}.*

1. *Vary $\int_A$ (gravity reading, named choice N28). Then $\delta\mathfrak{S}_q / \delta\!\int_A = 0$ yields the categorical Einstein equation*
   $$
     R_{\int} - \tfrac{1}{2}\mathrm{tr}(R_{\int})\mathrm{id}_A =  T_q[\nabla, \psi],
   $$
   *where $T_q$ is the stress-energy endomorphism constructed from the gauge and matter terms.*

2. *Vary $\nabla$ (gauge reading), for the action extended by the term $\int_A \circ \mathrm{tr}_A(F_\nabla \wedge_q \star_q F_\nabla)$, and assume that $\int_A \circ \mathrm{tr}_A$ vanishes on covariantly exact forms (the Stokes property). Then $\delta\mathfrak{S}_q / \delta\nabla = 0$ yields the categorical Yang–Mills equation*
   $$
     d_\nabla \star_q F_\nabla =  \star_q J_\psi
   $$
   *between $\mathrm{End}(A)$-valued $(n-1)$-forms, where the matter current $J_\psi \in \Omega^1(A)$ is defined by $\delta_\nabla \int_A(\psi^* \cdot D_\nabla\psi) = \int_A \mathrm{tr}_A(\delta\nabla \wedge \star_q J_\psi)$.*

What is known. In item (1), varying in $\int_A$ alone gives an equation $R_{\int} + c\,\mathrm{tr}(R_{\int})\,\mathrm{id}_A = T_q$ with $c$ undetermined, because $T_q$ is not yet defined as a variation of the gauge and matter terms. The coefficient $c = -\tfrac12$ is derived in [the trace-reversal contraction](#prop:palatini-trace-reversal), given that the gravity term $\mathrm{tr}(q \cdot R_{\int})$ is the Palatini four-form (named choice N28); there the variation is in the frame rather than in $\int_A$. Granting the equation, its categorical trace with $\mathrm{tr}(\mathrm{id}_A) = \dim A$ gives the consistency condition $\mathrm{tr}(T_q) = (1 - \tfrac12 \dim A)\,\mathrm{tr}(R_{\int})$. In item (2), the [canonical action](#prop:qou-canonical-action) has no term quadratic in $F_\nabla$ at order two; the first such term is in $\mathrm{tr}(\mathcal{D}_\nabla^{4})$. The formal variation moves $d_\nabla$ off $\delta\nabla$ by the Stokes property, but for $q \neq 1$ a correction of degree $n-1$ could arise from the failure of $\wedge_q$ to be graded commutative, and $\wedge_q$ is not defined in this setting. The abelian finite case at $q = 1$ is proved in [the variational equations](#prop:variational-equations).
