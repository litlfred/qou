Let $R$ be a commutative ring, $q \in R$ a unit, $A = \mathcal{O}_q(\mathrm{SU}(2))$ the coordinate algebra of the [quantum gauge group](#def:quantum-gauge-group), and $\nu$ the automorphism $(\alpha, \beta, \gamma, \delta) \mapsto (q^2\alpha, \beta, \gamma, q^{-2}\delta)$. For an $A$-bimodule $N$ on which $R$ acts centrally, let
$$
Q(N) = N \big/ \langle\, u\,n - n\,\nu(u) : u \in A,\ n \in N \,\rangle ,
$$
and let $L_jQ$ be the left derived functors of $Q$ on the category of these bimodules.

1. The functor $Q$ is right exact, and $Q(N) \cong \mathrm{Ext}^3_{A^e}(A, N)$, naturally in $N$.
2. For $0 \le i \le 3$ there is an isomorphism, natural in $N$,
$$
\mathrm{Ext}^i_{A^e}(A, N) \;\cong\; L_{3-i}Q(N).
$$
3. $L_jQ(N) = 0$ for every $N$ and every $j > 3$.

*Hochschild homology.* The Hochschild homology $H_j(A, -)$ consists of the left derived functors of $N \mapsto N/\langle un - nu\rangle$. Let $N^\nu$ be $N$ with the right action $n \cdot u = n\,\nu(u)$. The functor $N \mapsto N^\nu$ is an exact equivalence of categories, and $Q(N) = H_0(A, N^\nu)$. So $L_jQ(N) = H_j(A, N^\nu)$, and item 2 is the duality
$$
\mathrm{Ext}^i_{A^e}(A, N) \;\cong\; H_{3-i}(A, N^\nu)
$$
between Hochschild cohomology and Hochschild homology with a twist. For $q = 1$ the twist disappears.
