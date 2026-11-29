**Proof sketch.** This argument identifies the obstruction with $\kappa_n$ only after Steps 1 and 2 are granted: the [jet prolongation](#prop:jet-prolongation) provides at each level the Hopf algebra $T(A)$ with the splitting $r \circ \ell = \mathrm{id}_A$, which is not a quantum observable universe, so the stack of lifts in Step 1 is a stack of Hopf lifts over $T(A)$, and its banding by $\mathcal{B}$ in Step 2 is the hypothesis of the statement (proof in the case that the stack of Hopf lifts is a $\mathcal{B}$-banded gerbe).

By \cite[Theorem 4.17]{yekutieli2010}, any central extension of gerbes
banded by an abelian sheaf on a ringed space satisfies the lifting
criterion: an object in the base gerbe admits a lift to the total gerbe
if and only if its obstruction class in $H^2$ vanishes. One verifies that
the :refterm[brane]{#brane} tower fits this setup.

**Step 1 (jet prolongation is a gerbe).** By
[jet prolongation](#prop:jet-prolongation), the assignment
$(\mathbf{C}, A, \tau) \mapsto (\mathbf{C}, J^1(A), \tau', q)$ sends
level $n$ to level $n+1$, with the Hopf algebra $T(A)$ and the
splitting $r \circ \ell = \mathrm{id}_A$ at each level. The stack of
Hopf lifts over $T(A)$ is non-empty (constructed from $J^1(A)$), and
two lifts differing by an automorphism of $J^1(A)$ over $A$ are
2-isomorphic; this is the gerbe property assumed in the statement.

**Step 2 (banding by $\mathcal{B}$, the hypothesis of the
statement).** The banding hypothesis says that the automorphisms of a
Hopf lift over a fixed base are parameterised by the abelian sheaf
$\mathcal{B}$ of
[quantum characteristic classes](#def:quantum-characteristic-classes):
an automorphism of $J^1(A)$ compatible with the Hopf structure over
$T(A)$ is determined by a global section of $\mathcal{B}$. Granting
this, the gerbe is banded by $\mathcal{B}$ in the
sense of Yekutieli 2010 §1.3.

**Step 3 (obstruction matches $\kappa_n$).** Under the banding of
Step 2, the Giraud obstruction class of the level-$(n{+}1)$ gerbe
over the level-$n$ gerbe lives in $H^2(M; \mathcal{B})$ and coincides
with the categorical characteristic class $\kappa_n$ of the brane
tower at level $n$ — both arise from the same 2-cocycle classifying
the $\mathcal{B}$-torsor structure on the set of lifts.

**Conclusion.** \cite[Theorem 4.17]{yekutieli2010} applies with
obstruction class $\kappa_n$; the lift exists iff $\kappa_n = 0$,
which is precisely the categorical lifting condition.
