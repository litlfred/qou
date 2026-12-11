Let $\mathfrak{S}_q$ be the :refterm[categorical action]{#categorical-action}. The three variational equations are:

1. **Vary $\int_A$ (gravity reading, named choice N28)**: $\delta\mathfrak{S}_q / \delta\!\int_A = 0$ is postulated to yield the *categorical Einstein equation* (treated here as an independent hypothesis rather than derived by an explicit variation):
   $$
     R_{\int} - \tfrac{1}{2}\mathrm{tr}(R_{\int})\mathrm{id}_A =  T_q[\nabla, \psi],
   $$
   where $T_q$ is the stress-energy endomorphism constructed from the gauge and matter terms. The equation remains a hypothesis; its trace coefficient $-\tfrac12$ is derived, given that the gravity term is the Palatini four-form, in [the trace-reversal contraction](#prop:palatini-trace-reversal). That follows from named choice N28, which identifies the categorical gravity term $\mathrm{tr}(q \cdot R_{\int})$ with that four-form; then the left-hand side is the variation of the gravity term in the frame rather than in $\int_A$; the source $T_q$ is not yet defined as a variation of the gauge and matter terms.

2. **Vary $\nabla$ (gauge reading)**: assume that $\int_A \circ \mathrm{tr}_A$ vanishes on covariantly exact forms (the Stokes property). Then $\delta\mathfrak{S}_q / \delta\nabla = 0$ yields the *categorical Yang--Mills equation*:
   $$
     d_\nabla \star_q F_\nabla =  \star_q J_\psi,
   $$
   an equation between $\mathrm{End}(A)$-valued $(n-1)$-forms (it needs a term quadratic in $F_\nabla$; the [canonical action](#prop:qou-canonical-action) carries none at order two, and the first such term is in $\mathrm{tr}(\mathcal{D}_\nabla^{4})$, so this equation is for the action extended by that term), where $d_\nabla$ is the covariant exterior derivative and the matter current $J_\psi \in \Omega^1(A)$ is defined by $\delta_\nabla \int_A(\psi^* \cdot D_\nabla\psi) = \int_A \mathrm{tr}_A(\delta\nabla \wedge \star_q J_\psi)$. In the abelian case it is $d \star F = \star J$, the Ampère--Maxwell law.

3. **Vary $\psi$ (matter reading)**: $\delta\mathfrak{S}_q / \delta\psi = 0$ yields the *:refterm[categorical transport equation]{#categorical-transport}*:
   $$
     D_\nabla\psi =  0.
   $$
