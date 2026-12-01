Let $\mathfrak{S}_q$ be the :refterm[categorical action]{#categorical-action}. The three variational equations are:

1. **Gravity (vary $\int_A$)**: $\delta\mathfrak{S}_q / \delta\!\int_A = 0$ is postulated to yield the *categorical Einstein equation* (treated here as an independent hypothesis rather than derived by an explicit variation):
   $$
     R_{\int} - \tfrac{1}{2}\mathrm{tr}(R_{\int})\mathrm{id}_A =  T_q[\nabla, \psi],
   $$
   where $T_q$ is the stress-energy endomorphism constructed from the gauge and matter terms. The equation remains a hypothesis; its trace coefficient $-\tfrac12$ is derived, given that the gravity term is the Palatini four-form (named choice N26), in [the trace-reversal contraction](#prop:palatini-trace-reversal).

2. **Gauge (vary $\nabla$)**: $\delta\mathfrak{S}_q / \delta\nabla = 0$ yields the *categorical Yang--Mills equation*:
   $$
     d_\nabla \star_q F_\nabla =  \star_q J_\psi,
   $$
   an equation between $\mathrm{End}(A)$-valued $(n-1)$-forms, where $d_\nabla$ is the covariant exterior derivative and the matter current $J_\psi \in \Omega^1(A)$ is defined by $\delta_\nabla \int_A(\psi^* \cdot D_\nabla\psi) = \int_A \mathrm{tr}_A(\delta\nabla \wedge \star_q J_\psi)$. In the abelian case it is $d \star F = \star J$, the Ampère--Maxwell law.

3. **Matter (vary $\psi$)**: $\delta\mathfrak{S}_q / \delta\psi = 0$ yields the *:refterm[categorical transport equation]{#categorical-transport}*:
   $$
     D_\nabla\psi =  0.
   $$
