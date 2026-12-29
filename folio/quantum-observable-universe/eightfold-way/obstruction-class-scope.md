The cocycle groups used in the proof agree with Mathlib's group cohomology: $Z^2$ is Mathlib's $2$-cocycles and $B^2$ its
$2$-coboundaries for the trivial representation on $\mathbb Z/3$ (`Z2_eq_cocycles₂`, `B2_eq_coboundaries₂`). So the class is the
standard one. These two equalities are stated for $\Gamma$ in `Type`, which covers the fundamental group of a $3$-manifold.

Three steps are not formalised. The Ptolemy obstruction lives in the relative group $H^2(M, \partial M; \mathbb Z/3)$, not in
$H^2(\Gamma; \mu_3)$. That negating the cocycle acts on the Ptolemy variety as $u \mapsto u^2$ is checked by computation, not in Lean.
No instance of the hypothesis class is built for representations of a particular knot group. And the statement says
nothing about whether a representation in a non-trivial class exists for a given manifold, which is a separate
computational question.
