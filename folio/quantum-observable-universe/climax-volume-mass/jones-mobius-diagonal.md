*Let*
$$
  K_q(s,t) \;=\; \mathrm{tr}\bigl(\Delta(\varrho(s)) \otimes \Delta(\varrho(t))\bigr)
$$
*be the categorical Möbius two-point kernel of [categorical Möbius energy](#prop:mobius-energy), which collapses to the repulsive $1/\lvert\varrho(s)-\varrho(t)\rvert^2$ as $q \to 1$ ([Frobenius–Hopf kernel](#lem:mobius-energy-frobenius-kernel)). Write the Hadamard finite-part decomposition of the categorical Möbius energy obtained by excising the diagonal,*
$$
  E_{\mathrm{cat}}(\varrho)
  \;=\;
  \underbrace{T_{\mathrm{reg}}(\varrho)}_{\text{regularized two-point}}
  \;-\;
  \underbrace{C(\varrho)}_{\text{diagonal contact}} .
$$
*Assume the contact hypothesis: the contact coefficient $C(\varrho)$ is the fundamental ($N=2$) Markov trace of a braid $\beta_K$ whose closure is the knot $K$ of $\varrho$,*
$$
  C(\varrho) \;=\; \mathrm{tr}_M(\rho(\beta_K)).
$$
*Then*
$$
  \mathrm{tr}_M(\rho(\beta_K)) \;=\; T_{\mathrm{reg}}(\varrho) \;-\; E_{\mathrm{cat}}(\varrho).
$$
*The fundamental Markov trace of $\beta_K$ is the diagonal contact term that the Möbius renormalization subtracts.*

The Jones-polynomial form of this identity, and what the converse map loses, are in [the normalisation remark](#rem:jones-mobius-diagonal-normalisation).
