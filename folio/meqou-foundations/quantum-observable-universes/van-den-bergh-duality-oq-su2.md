Let $R$ be a commutative ring, $q \in R$ a unit, $A = \mathcal{O}_q(\mathrm{SU}(2))$ the coordinate algebra of the [quantum gauge group](#def:quantum-gauge-group), and $\nu$ the automorphism $(\alpha, \beta, \gamma, \delta) \mapsto (q^2\alpha, \beta, \gamma, q^{-2}\delta)$. One considers $A$-bimodules on which $R$ acts centrally.

The *Hochschild homology* $H_j(A, -)$ is the $j$-th left derived functor of $N \mapsto N / \langle\, un - nu : u \in A,\ n \in N \,\rangle$. For a bimodule $N$ let $N^\nu$ be $N$ with the same left action and with the right action $n \cdot u = n\,\nu(u)$.

1. For $0 \le i \le 3$ there is an isomorphism, natural in the bimodule $N$,
$$
\mathrm{Ext}^i_{A^e}(A, N) \;\cong\; H_{3-i}(A, N^\nu).
$$
2. $H_j(A, N) = 0$ for every bimodule $N$ and every $j > 3$.

Together with $\mathrm{Ext}^i_{A^e}(A, N) = 0$ for $i > 3$, from [the theorem on the rigid dualizing complex](#thm:rigid-dualizing-oq-su2), this compares Hochschild cohomology and Hochschild homology in all degrees. For $q^2 = 1$ the twist disappears.

Twisted dualities of this kind for Noetherian Hopf algebras are studied in \cite{brown-zhang-2008}. The proof below does not use them.
