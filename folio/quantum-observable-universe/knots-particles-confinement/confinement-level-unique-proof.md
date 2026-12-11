**Proof.** A confinement level is defined as a least element of a set of
natural numbers, and a least element is unique whenever it exists. The proof
is the standard argument for that fact, applied to the set of levels at which
$T_w$ lies in the filtration.

Let $S = \{\ell \in \mathbb{N} : T_w \in J^\ell(q)\}$, and suppose
$\ell_1$ and $\ell_2$ are both confinement levels, that is, both lie in $S$ and
each is at most every element of $S$. Since $\ell_2 \in S$ and $\ell_1$ is a
lower bound of $S$, $\ell_1 \le \ell_2$. Exchanging the roles gives
$\ell_2 \le \ell_1$, so $\ell_1 = \ell_2$ by antisymmetry of $\le$.

Only the definition of a least element is used. The monotonicity of the
filtration and the nonemptiness of $S$, recorded in the statement, matter for
the existence of the level, not for its uniqueness. The Lean theorem
`QOU.BraidKnot.ConfinementLevel.unique` is this argument and depends on no
axioms. $\square$
