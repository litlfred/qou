Take the [winding form](#meqou-geometry-and-mass:prop:oriented-closed-braid-winding-form) as the form of an oriented closed braid. Then the :refterm[fermion--boson decomposition]{#meqou-foundations:fermion-boson-decomposition} agrees with the [knot--link division](#prop:fermion-boson-knot-link) of the $T(2,n)$ torus family:

- a **knot** (odd $n$, 1 component) is a **fermion**: $\alpha_{\neq 0} \neq 0$;
- a **link** (even $n$, 2 components) with antiparallel strands is a sum of **bosons**: $\alpha_{\neq 0} = 0$.

This is what the [eigenform proposition](#prop:winding-eigenforms) proves, for a circle with $r + s \neq 0$, such as the [time loop](#meqou-foundations:def:reeb-time-loop).

**What the rule takes as given.** That the winding form represents the particle of the braid is a definition. The antiparallel orientation of a link is a choice too. With the parallel orientation of the standard torus link, the two windings agree and the weights add, so the link has non-zero weight. Under the adjoint action, $(r,s) = (1,-1)$, every closed braid has weight zero and the rule fails.

**What the rule does not cover.** It concerns the two-strand torus family $T(2,n)$ only. In the primary model the :refterm[electron]{#electron-knot} is the three-strand braid $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the two-component positive Hopf link $T(2,2)$. A closed braid on an odd number of strands has [non-zero winding](#prop:closure-winding-weight), so its winding form has non-zero weight, although its closure is a link. The weight belongs to the braid and not to the link type. Whether the statistics of the electron follow from this weight is pending.

**Spin.** Finkelstein labels a knot with $N$ crossings by the representation of $\mathrm{SU}_q(2)$ of spin $N/2$ \cite{finkelstein2007}. A full turn then acts by the sign $(-1)^N$, which for $T(2,n)$ is $-1$ exactly when $n$ is odd, that is, for knots. This gives the same division of the family by spin instead of weight, and it too rests on the choice of label.
