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

A raw Markov trace depends on the braid, not only on its closure. With the
writhe $e$ and strand count $n$ of $\beta_K$, the normalisation of
[the Markov pair](#prop:markov-pair-z2) and the
[Jones–Markov theorem](#thm:jones-markov-trace) turn the right-hand side into
the Jones polynomial, so under the hypothesis
$q^{-2e}\,[2]_q^{\,n-1}\,C(\varrho) = J_K(q)$.

*The rearrangement.* Solving $E_{\mathrm{cat}} = T_{\mathrm{reg}} - C$ for
$C$ and applying the normalisation gives
$J_K(q) = q^{-2e}\,[2]_q^{\,n-1}\bigl(T_{\mathrm{reg}}(\varrho) - E_{\mathrm{cat}}(\varrho)\bigr)$:
up to that normalisation, the Jones polynomial is the self-energy the
renormalization removes. One consequence is
worth stating, because it is a test of the hypothesis rather than a proof of
it. The left-hand side is an isotopy invariant, while $T_{\mathrm{reg}}$ and
$E_{\mathrm{cat}}$ each depend on the embedding $\varrho$. So, with $\beta_K$ and hence $e$ and $n$ fixed, the hypothesis forces
$q^{-2e}\,[2]_q^{\,n-1}(T_{\mathrm{reg}} - E_{\mathrm{cat}})$ to be unchanged
under isotopy, even though $T_{\mathrm{reg}}$ and $E_{\mathrm{cat}}$ are not.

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

In the Lean proof the two steps are composed rather than restated. The
rearrangement is a two-line identity in any additive group: substituting
$C = \mathrm{tr}_M(\rho(\beta_K))$ into $E_{\mathrm{cat}} = T_{\mathrm{reg}} - C$ and
cancelling gives $\mathrm{tr}_M(\rho(\beta_K)) = T_{\mathrm{reg}} - E_{\mathrm{cat}}$. The
normalisation is the Jones–Markov theorem over the commutative ring $R$, used in two
of its parts. Uniqueness: any Markov trace family at $z = q^3/(q^2+1)$ agrees with the
one the theorem constructs, so it does not matter which family the contact hypothesis
refers to. The closure formula: when $q - q^{-1}$ is not a zero divisor, every
invariant with the Jones skein relation and value $1$ on the unknot equals
$[2]_q^{\,n-1} q^{-2e}\,\mathrm{tr}_M$ on closed braids. Putting the rearranged trace
into that formula gives
$J_K(q) = [2]_q^{\,n-1} q^{-2e}\bigl(T_{\mathrm{reg}}(\varrho) - E_{\mathrm{cat}}(\varrho)\bigr)$.
The contact hypothesis remains a hypothesis: nothing here computes the Hadamard
residue of the kernel. $\blacksquare$
