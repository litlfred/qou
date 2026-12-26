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
*A raw Markov trace depends on the braid, not only on its closure. Let the values lie in a commutative ring $R$ in which $q$ and $[2]_q = q + q^{-1}$ are units and $q - q^{-1}$ is not a zero divisor, the hypotheses of the [Jones–Markov trace](#thm:jones-markov-trace). With the writhe $e$ (the exponent sum) and strand count $n$ of $\beta_K$, the normalisation of [the Markov pair](#prop:markov-pair-z2) turns $C(\varrho)$ into the Jones polynomial of $K$ ([Jones–Markov trace](#thm:jones-markov-trace)),*
$$
  q^{-2e}\,[2]_q^{\,n-1}\,C(\varrho) \;=\; J_K(q).
$$
*Consequently*
$$
  J_K(q) \;=\; q^{-2e}\,[2]_q^{\,n-1}\bigl(T_{\mathrm{reg}}(\varrho) \;-\; E_{\mathrm{cat}}(\varrho)\bigr):
$$
*Up to that normalisation, the fundamental Jones polynomial is exactly the self-energy that the Möbius renormalization subtracts. The fundamental Jones data embeds into the Möbius two-point data as its contact / diagonal term; the converse map loses the off-diagonal fusion content $\Delta(e_\lambda) = \sum_{\mu\nu} N^\lambda_{\mu\nu}\, e_\mu \otimes e_\nu$.*
