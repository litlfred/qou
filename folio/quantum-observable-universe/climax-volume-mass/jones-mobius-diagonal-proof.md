**Proof.** The lemma has one substantive input and one piece of algebra. The input is the
identification of the diagonal contact coefficient $C(\varrho)$ of the
two-point kernel with the fundamental Markov trace of the braid presenting the
knot; the algebra is that once $C$ is known, the renormalization identity can
be solved for it. The identification is the lemma's contact hypothesis, so the
lemma is conditional on it, and the rest follows by rearrangement.

*The decomposition.* The kernel $K_q(s,t)$ is singular on the diagonal
$s = t$: by [the Frobenius–Hopf kernel lemma](#lem:mobius-energy-frobenius-kernel)
it behaves like $1/\lvert \varrho(s) - \varrho(t) \rvert^2$ near $q = 1$, and the
double integral over $S^1 \times S^1$ diverges there. The Hadamard finite part
splits the integral into a regularized two-point value $T_{\mathrm{reg}}(\varrho)$
and the coefficient $C(\varrho)$ of the divergent contact term, and the
categorical Möbius energy is defined as their difference,
$E_{\mathrm{cat}} = T_{\mathrm{reg}} - C$. This is the categorical form of the
O'Hara and Freedman–He–Wang regularization, where the subtracted term is the
self-energy of the curve.

*The identification (the contact hypothesis).* The contact term pairs each point of the
filament with itself, so on the diagonal the comultiplied pair
$\Delta(\varrho(s)) \otimes \Delta(\varrho(t))$ is evaluated against a single
strand closed up by the trace. The contact hypothesis of the statement says
that this coincidence residue is the fundamental ($N = 2$) Markov trace of the braid $\beta_K$ whose closure
is the knot:

$$
  C(\varrho) = \mathrm{tr}_M\bigl(\rho(\beta_K)\bigr).
$$

By the [Jones–Markov theorem](#thm:jones-markov-trace) the right-hand side is
the Jones polynomial $J_K(q)$, so under the hypothesis $C(\varrho) = J_K(q)$.

*The rearrangement.* Substituting $C = J_K$ into
$E_{\mathrm{cat}} = T_{\mathrm{reg}} - C$ and solving gives
$J_K(q) = T_{\mathrm{reg}}(\varrho) - E_{\mathrm{cat}}(\varrho)$: the Jones
polynomial is the self-energy the renormalization removes. One consequence is
worth stating, because it is a test of the hypothesis rather than a proof of
it. The left-hand side is an isotopy invariant, while $T_{\mathrm{reg}}$ and
$E_{\mathrm{cat}}$ each depend on the embedding $\varrho$. So the hypothesis
forces the difference $T_{\mathrm{reg}} - E_{\mathrm{cat}}$ to be unchanged
under isotopy, even though its two terms are not.

*Strictness.* The map from the two-point data to its diagonal coefficient
keeps one number and forgets the off-diagonal part of the kernel. That part
carries the comultiplication's fusion coefficients,
$\Delta(e_\lambda) = \sum_{\mu\nu} N^\lambda_{\mu\nu}\, e_\mu \otimes e_\nu$, which
the single trace $\mathrm{tr}_M(\rho(\beta_K))$ does not determine. So the Jones
data sits inside the Möbius two-point data as its contact term, and the
converse map loses information.

*Scope.* This is the fundamental ($N = 2$) case. The $N$-coloured contacts form
the coloured Markov traces $\mathrm{tr}_M^{(N)}(\rho(\beta_K))$; the lemma is the
first of these and says nothing about their limit.

The Lean declaration `QOU.Braiding.JonesMobiusDiagonal.markov_eq_mobius_contact` checks the rearrangement over any additive group: it takes the contact hypothesis $C = \mathrm{tr}_M(\rho(\beta_K))$ and the finite-part decomposition $E_{\mathrm{cat}} = T_{\mathrm{reg}} - C$ as the two fields of the class `JonesMobiusDiagonal`, which has no instance, and derives $\mathrm{tr}_M(\rho(\beta_K)) = T_{\mathrm{reg}} - E_{\mathrm{cat}}$. The identification of the Markov trace with $J_K(q)$ is the [Jones–Markov theorem](#thm:jones-markov-trace), and the strictness paragraph is not formalised. $\blacksquare$
