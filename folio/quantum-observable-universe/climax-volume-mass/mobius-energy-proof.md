The idea is to compare the two double integrals integrand by integrand at
$q = 1$. Both are integrals over pairs of points $(s, t)$ on the circle; the
classical one weights a pair by the inverse square of its chord minus the
inverse square of its arc. So it is enough to see that, in the limit, the
categorical integrand produces the same inverse-square term, that its
treatment of the diagonal produces the same subtraction, and that what is
left over is a fixed multiple and a fixed shift. Each comparison uses
one hypothesis of the statement: the first rests on the two reductions of
[the kernel lemma](#lem:mobius-energy-frobenius-kernel), the second on the
regularisation hypothesis (R), and the third on the normalisation hypothesis
(N). The construction does not yet derive these, so the result is conditional
on them.

*Step 1: the two-point kernel.* Away from the diagonal, the categorical
integrand is the Frobenius–Hopf kernel
$\mathrm{tr}\bigl(\Delta(\varrho(s)) \otimes \Delta(\varrho(t))\bigr)$ paired,
through $\star_q$, with the line-element factor
$\lVert d\varrho/ds \wedge_q d\varrho/dt \rVert$. By
[the kernel lemma](#lem:mobius-energy-frobenius-kernel), at each pair with
$\varrho(s) \neq \varrho(t)$ the kernel tends to
$1/\lvert \varrho(s) - \varrho(t) \rvert^2$ as $q \to 1$. This is exactly the
first term of the classical integrand, and it is the term that makes the
classical energy singular: as $t \to s$ it grows like
$1/(s - t)^2$, which is not integrable on $S^1 \times S^1$.

*Step 2: the diagonal.* Removing the diagonal from the domain does not by
itself cure that singularity, because the divergence comes from pairs that
are close to the diagonal, not from the diagonal itself. The classical energy
cures it by subtracting $1/D(\varrho(s), \varrho(t))^2$: near the diagonal
chord and arc agree to second order, so the difference of the two inverse
squares stays bounded and the integral converges. The categorical side must
therefore supply a matching subtraction. In the Hopf structure the natural
candidate is the self-pairing through the antipode,
$\int_A\bigl(\varrho(s)^* \cdot S(\varrho(s))\bigr)$, which removes the
contribution of a point paired with itself. Hypothesis (R) of the statement
says that in the limit this self-pairing contributes exactly
$-1/D(\varrho(s), \varrho(t))^2$, up to terms whose integral does not depend
on $\varrho$.

*Step 3: the normalisation.* At $q = 1$ the deformed wedge and the Frobenius
form become their classical counterparts, and the remaining factors in front
of the kernel combine into a multiple of the classical line element
$\lvert \varrho'(s) \rvert \lvert \varrho'(t) \rvert$. The wedge factor
$\lVert d\varrho/ds \wedge d\varrho/dt \rVert$ by itself is
$\lvert \varrho'(s) \rvert \lvert \varrho'(t) \rvert \sin\theta$, where
$\theta$ is the angle between the two tangents, so the multiple is not forced by
the wedge alone; hypothesis (N) of the statement fixes it to be
$\tfrac14 \lvert \varrho'(s) \rvert \lvert \varrho'(t) \rvert$.

*Conclusion.* With Step 1 for the singular term, (R) for the subtraction and
(N) for the prefactor, the limit of the categorical integrand is
$\tfrac14$ times the classical integrand plus terms whose integral is
independent of $\varrho$. Integrating over $S^1 \times S^1$, and taking the limit $q \to 1$ under the integral, gives
$\lim_{q \to 1} E_{\mathrm{cat}}(\varrho) = \tfrac14 E(\varrho) + \text{const}$.
The constant collects the $\varrho$-independent terms of (R); nothing in the
argument pins it down, which is why the proposition records only the affine
shape of the limit and its slope.

*Möbius invariance.* The classical energy $E$ is invariant under Möbius
transformations of the ambient space (Freedman–He–Wang). Because the limit
is an affine function of $E$ with a fixed slope and shift, it inherits that
invariance: a Möbius image of $\varrho$ has the same classical energy and
hence the same limiting categorical energy. Invariance of $E_{\mathrm{cat}}$
at $q \neq 1$ is a separate statement and is not used.

*Scope.* The identity is stated in the archimedean realisation
$K = \mathbb{R}$, since its right-hand side is a Lebesgue integral on
$S^1 \times S^1$. Under a surreal lift (see
[appendix on surreal lift](#app:surreals)), the left-hand side lifts verbatim
and $\lim_{q \to 1}$ becomes $\mathrm{st} \circ \text{eval}_{q = 1 + \varepsilon}$;
the right-hand side remains in $\mathbb{R}$ as an external anchor.

The Lean declaration `QOU.BraidsAndKnots.mobius_energy` checks the conclusion step for an integration functional known only through its linearity: from the two kernel reductions, (R) with its constant $c$, and (N), it rewrites the limiting integrand as $\tfrac14$ times the classical one plus the remainder and concludes $\lim_{q \to 1} E_{\mathrm{cat}}(\varrho) = \tfrac14 E(\varrho) + c$ with the same $c$ for every curve. It takes as a further hypothesis that the limit passes under the integral, which the argument above also uses and does not prove. Möbius invariance and the surreal lift are not formalised. $\square$
