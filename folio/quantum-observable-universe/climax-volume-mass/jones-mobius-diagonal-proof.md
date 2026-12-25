The lemma has one substantive input and one piece of algebra. The input is the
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

*The rearrangement.* Solving $E_{\mathrm{cat}} = T_{\mathrm{reg}} - C$ for
$C$ and substituting the hypothesis gives
$\mathrm{tr}_M(\rho(\beta_K)) = T_{\mathrm{reg}}(\varrho) - E_{\mathrm{cat}}(\varrho)$.
This is the whole of the conclusion; it uses only that the energies take
values in an additive group.

*Scope.* This is the fundamental ($N = 2$) case. The $N$-coloured contacts form
the coloured Markov traces $\mathrm{tr}_M^{(N)}(\rho(\beta_K))$; the lemma is the
first of these and says nothing about their limit.

In the Lean, `markov_eq_mobius_contact` carries the contact hypothesis as the field `contact_is_markov` and the finite-part decomposition as a second field, and concludes $\mathrm{tr}_M(\rho(\beta_K)) = T_{\mathrm{reg}} - E_{\mathrm{cat}}$ over any additive group. $\blacksquare$
