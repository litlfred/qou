The :refterm[fermion--boson decomposition]{#fermion-boson-decomposition} coincides with the knot--link decomposition of the $T(2,n)$ torus family on :refterm[Bring's surface]{#brings-surface} ([component count](#prop:fermion-boson-knot-link)):

- a **knot** (odd $n$, 1 component) is a **fermion**: $\alpha_{\neq 0} \neq 0$;
- a **link** (even $n$, 2 components) is a **boson**: $\alpha_{\neq 0} = 0$.

For even $n$ the two components of $T(2,n)$ are oriented antiparallel, so that their windings around the Reeb direction are opposite; with the parallel orientation of the standard torus link the two windings agree and the torus weights add rather than cancel.

The conjecture concerns the two-strand torus family $T(2,n)$ only. In the primary model the :refterm[electron]{#electron-knot} is the three-strand braid $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the two-component positive Hopf link $T(2,2)$; its fermionic statistics are not decided by this component-parity rule and are pending (whereas the single-component trefoil alternative $T(2,3) = 3_1$ sits at odd $n = 3$). The resulting two-strand torus assignments cover $2 \le n \le 9$.

**What is proved.** Suppose that the torus weight of a configuration is the total winding of its strands. Then the rule holds: by the [torus weight of a closed braid](#prop:closure-winding-weight), a knot $T(2,n)$ has non-zero weight for either orientation, and a link has weight zero exactly for the antiparallel orientations. The same proposition gives every closed braid on an odd number of strands a non-zero weight. So the three-strand braid $\sigma_0\sigma_1\sigma_0$ is a fermion in this reading, although its closure is the link $T(2,2)$. The weight belongs to the braid and not to the link type.

**What is pending.** The identification of the torus weight with the winding is an assumption, and it depends on how a form is attached to the braid. The [categorical Reeb generator](#def:categorical-reeb) acts by the adjoint coaction, and if the form is a trace of matrix coefficients around the closure, its weight is zero for every braid. In that reading every $T(2,n)$ is a boson and the rule fails for knots. What remains is to derive from the axioms a form whose weight is the winding, and the antiparallel orientation of links.

**Spin.** Finkelstein labels a knot with $N$ crossings by the representation of $\mathrm{SU}_q(2)$ of spin $N/2$ \cite{finkelstein2007}. A full turn then acts by the sign $(-1)^N$, which for $T(2,n)$ is $-1$ exactly when $n$ is odd, that is, for knots. This gives the same division of the family by spin instead of weight, and it too rests on the choice of label.
