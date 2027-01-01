**Depth never drops under commutators.** The commutator of braids of depths $c$ and $d$ has depth at least $c + d$, and a product has at least the smaller of the two depths. So [depth](#def:braid-depth) orders braids by how far they are from the identity. It is an order and not an energy.

**Two and three strands.** On two strands the pure braids are the powers of the full turn, so everything except the identity has depth one. On three strands a braid has depth one unless every two of its strands are unlinked. If they are, its depth is at least two. The first example is the commutator of the two neighbouring full turns. In every braided category, for any three objects $X$, $Y$, $Z$,
$$
  [\,M_{X,Y},\, M_{Y,Z}\,] \;=\; (\sigma_0 \sigma_1^{-1})^3 ,
$$
where $\sigma_0$ and $\sigma_1$ are the crossings of neighbours. It says how far two full turns are from commuting. If one of them is a phase, it is the identity. Up to conjugation and inverses it does not matter which two of the three full turns are taken.

**What can be seen at a given precision.** Let the crossing of a strand with itself satisfy $\sigma^2 = 1 + h\sigma$. The full turn is then $1$ plus a multiple of $h$, and the commutator of $1 + h^c x$ and $1 + h^d y$ is $1$ plus a multiple of $h^{c+d}$. So a braid of depth $d$ acts as $1$ plus a multiple of $h^d$, and at precision $h^d$ braids of depth $d$ or more cannot be told from the identity. Each level $\gamma_d/\gamma_{d+1}$ is finitely generated, because $P_n$ is; for three strands the ranks begin $3, 1, 2, 3, 6$. An observer who works to a fixed power of $h$ therefore meets finitely many levels, each described by finite data. This is a consequence of the equation for $\sigma$, and not a further axiom.

**There is no last level.** Every depth occurs on three strands. Deeper braids are corrections of higher order in $h$. They are not absent, and a more precise observation sees them.

**What depth does not do.** It does not single out a braid. Multiplying by a braid of greater depth keeps the depth, and in general changes the trace.
