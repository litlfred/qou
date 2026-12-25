A raw Markov trace depends on the braid, not only on its closure. With the writhe $e$ and strand count $n$ of $\beta_K$, the normalisation of [the Markov pair](#prop:markov-pair-z2) and [the Jones–Markov theorem](#thm:jones-markov-trace) give $q^{-2e}\,[2]_q^{\,n-1}\,\mathrm{tr}_M(\rho(\beta_K)) = J_K(q)$. Combined with [the diagonal lemma](#lem:jones-mobius-diagonal), this reads

$$
  J_K(q) \;=\; q^{-2e}\,[2]_q^{\,n-1}\bigl(T_{\mathrm{reg}}(\varrho) - E_{\mathrm{cat}}(\varrho)\bigr):
$$

up to that normalisation, the fundamental Jones polynomial is the self-energy that the Möbius renormalization removes. This is a test of the contact hypothesis rather than a consequence of the formal content. The left-hand side is an isotopy invariant, while $T_{\mathrm{reg}}$ and $E_{\mathrm{cat}}$ each depend on the embedding $\varrho$. So, with $\beta_K$ fixed, the hypothesis forces their difference to be unchanged under isotopy.

*A reading of strictness.* The map from the two-point data to its diagonal coefficient keeps one number and forgets the off-diagonal part of the kernel. That part carries the fusion coefficients of the comultiplication, $\Delta(e_\lambda) = \sum_{\mu\nu} N^\lambda_{\mu\nu}\, e_\mu \otimes e_\nu$, which the single trace $\mathrm{tr}_M(\rho(\beta_K))$ does not determine. In this sense the Jones data sits inside the Möbius two-point data as its contact term, and the converse map loses information. This is not formalised.
