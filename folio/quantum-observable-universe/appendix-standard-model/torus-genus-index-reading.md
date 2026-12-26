A torus knot $T(p, r)$ with $2 \le p < r$ and $\gcd(p, r) = 1$ has Seifert genus $g$ with $2g = (p-1)(r-1)$ \cite{rolfsen}. That formula is cited, not formalised: `TorusGenusIndexReading` takes it as the definition of genus and, in this normal form, proves:

1. The torus knots of genus $4$ are exactly $T(2,9)$ and $T(3,5)$ (`torusGenus_four_iff`). This is the [genus-four classification](#prop:torus-knot-genus-four-unique) again.
2. The only torus knot of genus $1$ is the trefoil $T(2,3)$ (`torusGenus_one_iff`).
3. For $r > 2$, $T(2, r)$ has genus $g$ if and only if $r = 2g+1$ (`twoStrand_genus_iff`).
4. Both $T(2,9)$ and $T(3,5)$ have genus $4$, so the 2-strand knot is not the only torus knot of that genus (`twoStrand_not_unique_at_four`).
5. Put $N(g) = 2g+1$. Then $N(4) = 9$ and $N(1) = 3$ are the labels of the 2-strand torus knots of genus $4$ and $1$, and over a commutative ring with $q$ a unit, $P_{N(4)} = [9]_q[10]_q$ and $P_{N(1)} = [3]_q[4]_q$ (`genusIndex_reading`), with $P_N$ as in [the pair family](#prop:parabolic-pair-family).

So the rule "$N$ is the label of the 2-strand torus knot of the sector's genus" returns both indices of the pair family. Given genus $4$, item 1 fixes the knot pair that [the Chern–Simons block](#rem:em-coupling-chern-simons) places on Bring's surface.

> **Scope.** This is a reading, not a derivation. The rule $N = 2g+1$ was found with both targets known, so it is post hoc. Two choices stay open: why the 2-strand knot $T(2,9)$, and not $T(3,5)$, sets the α_EM index (item 4), and why the meson sector has genus $1$. The genus is input here, not derived. No measured value appears.
