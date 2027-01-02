Let $c$ be a [network](#def:electrical-network) on a finite set $V$ over a commutative ring $R$, with :refterm[response]{#network-response} $\Lambda_S$ on each $S \subseteq V$.

1. *Elimination in stages.* For $S' \subseteq S$, the pairs of $\Lambda_{S'}$ are exactly the restrictions to $S'$ of the pairs $(f, g)$ of $\Lambda_S$ with $g = 0$ on $S \setminus S'$. So passing to $S'$ through $S_1$ or through $S_2$, for any $S_1, S_2 \supseteq S'$, gives the same relation: vertices can be eliminated one at a time in any order, and no pivot has to be invertible.
2. *A matrix computes the resistance.* Ground the network at $r \in V$: let $L^{(r)}$ be the matrix of $\Delta$ on the vertices other than $r$, and let $T_r = \det L^{(r)}$ be the *Kirchhoff cofactor*. If $T_r$ is a unit of $R$, then $R(a,b)$ is defined for all $a, b \in V$, and
$$
R(a,b) = T_r^{-1}\,(A_{aa} - A_{ab} - A_{ba} + A_{bb}),
$$
where $A$ is the adjugate of $L^{(r)}$, with $A_{xy} = 0$ when $x = r$ or $y = r$.
3. *The ground vertex does not matter.* If $T_r$ and $T_{r'}$ are both units, the two matrices give the same value.

<!-- chart-declaration: this statement says what a chart computes: the grounded matrix is one chart of the coordinate-free response, and item 3 proves that the chart does not matter -->
