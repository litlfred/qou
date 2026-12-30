The chain from the algebra to :refterm[Bring's surface]{#meqou-foundations:brings-surface} runs:

1. **QOU axioms** give $G = \mathrm{SU}_q(2)$ with braiding on $V_1^{\otimes n}$, producing $H_n(q)$.
2. **Strand count closure**: Only $m \in \{2, 3\}$ contribute new torus knots. The algebra is $H_2(q) \oplus H_3(q)$, with $5$ irreps.
3. **Hecke completeness**: The evaluation matrix must have rank $5$, which first occurs at $g = 4$.
4. **Chebyshev overflow**: At $g = 4$, $a_9$ fits (degree $4$), and $a_{11}$ overflows (degree $5$).
5. **Ideal**: The component of $a_p$ in the genus-filtration ideal $\mathfrak{I}_4 = (u^5)$ is nonzero for $p \geq 11$.
6. **Curvature**: The level-$(g+1)$ coefficient of $a_p$ is $\binom{(p-1)/2 + g + 1}{2g+2}$, a positive integer for $p \geq 2g + 3$, and it multiplies a [curvature term of $d_q^2$](#lem:hecke-genus-curvature). It is $1$ only for $p = 2g + 3$.
7. **Bring surface**: $\Sigma_4$ is the unique genus-$4$ curve with maximal symmetry ($S_5$), fixed by $\chi_{\mathrm{eu}}(M_0) = -6$.

**Step 3 does not hold, so the chain does not deliver the genus.** The evaluation matrix is block-diagonal, because a $T_{r,s}$ is a closure on $r$ strands and so evaluates only in the $H_r(q)$ columns. At $g = 4$ its rank is at most $2 + 2 = 4$, for every $q$ ([the block-rank remark](#rem:torus-evaluation-block-rank)). What step 3 can support is the weaker *count* statement: $g = 4$ is the least genus at which the number of embeddable $T_{r,s}$, $r \in \{2,3\}$, reaches the five irreducibles. A count of five vectors is not a spanning set, so steps 4 through 7 take $g = 4$ as given rather than receiving it from step 2.

**What the chain does establish is step 1, and independently of $\chi$.** The [continuum axiom](#meqou-foundations:def:quantum-observable-universe) (N0, former :refterm[N46]{#meqou-foundations:named-choice-n46}) gives $\dim V = 2$, and the volume axiom $\Lambda^2 V \cong \emptystrand$ with the dagger condition and $\det = 1$ then gives $G \subseteq \mathrm{SU}(2)$. No Euler characteristic, genus, or reference to Bring's surface enters the argument. So step 1 is not a place where $\chi = -6$ re-enters, and the chain is not circular *there*. It is instead incomplete at step 3.

**Consequently Bring's surface is an input to the chain, not a consequence of it.** With step 3 unavailable, nothing in steps 1 and 2 selects genus $4$, and Bring's surface enters through the genus rather than being produced by it.
