*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Haar state thermal reflection positivity proposition](#meqou-geometry-and-mass:prop:haar-state-thermal-reflection-positivity); this annex entry preserves the original cross-reference target and annex context.

Let $K$ be a linearly ordered commutative ring and $q \in K$ a unit with $q > 1$, such that $q^n - 1$ is a unit for every $n \ge 1$. Let $h$ be the Haar state of $\mathcal{O}_q(\mathrm{SU}(2))$ over $K$, with the Reeb flow $\varphi_u$ of the :refterm[thermal circle]{#meqou-foundations:reeb-thermal-circle}.

1. $h$ has :refterm[reflection positivity]{#thermal-reflection-positivity} on the half circle.
2. For a finite list $F$ of words the sum $\sum_{l, l' \in F} h(\Theta(l)\,l')$ is zero if and only if the values of the words in $F$ add up to $0$.
3. No rotation of the circle can take the place of the reflection. For every unit $v$, $h(\varphi_v(\alpha)\,\alpha) = 0$, although $\alpha \ne 0$.

The same holds for the invariant form of any algebra on which $\mathcal{O}_q(\mathrm{SU}(2))$ coacts with only the scalars invariant: with the value $1$ on the unit, that form is the average of the coaction over $h$, and it is reflection positive when the algebra has a state.

Formal statement of the last paragraph: [the invariant form is the Haar average](../../quantum-observable-universe/lean/CompactQuantumMetrics/OqSU2ComoduleThermal.lean).
