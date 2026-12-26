The cocycle groups used in the proof agree with Mathlib's group cohomology: $Z^2$ is Mathlib's $2$-cocycles and $B^2$ its
$2$-coboundaries for the trivial representation on $\mathbb Z/3$ (`Z2_eq_cocycles₂`, `B2_eq_coboundaries₂`). So the class is the
standard one. These two equalities are stated for $\Gamma$ in `Type`, which covers the fundamental group of a $3$-manifold.

Three steps are not formalised. The Ptolemy obstruction lives in the relative group $H^2(M, \partial M; \mathbb Z/3)$, not in
$H^2(\Gamma; \mu_3)$. For Ptolemy systems over a commutative ring $R$ written as signed sums of monomials with $\mu_3$ coefficients, Lean proves that a ring endomorphism $\sigma$ of $R$ with $\sigma(u) = u^2$ and $u^3 = 1$ carries each solution of the $c$-twisted system to a solution of the $(-c)$-twisted system (`isSolution_negSystem`), and that for a ring automorphism $\sigma$ one system has an $R$-point if and only if the other does (`exists_isSolution_negSystem_iff`); that snappy's equations have this shape is checked by computation, not in Lean. Lean does not show that the duality $\rho \mapsto \rho^{-T}$ acts on the Ptolemy variety as this $\sigma$-transport.
No instance of the hypothesis class is built for representations of a particular knot group. And the statement says
nothing about whether a representation in a non-trivial class exists for a given manifold, which is a separate
computational question.
