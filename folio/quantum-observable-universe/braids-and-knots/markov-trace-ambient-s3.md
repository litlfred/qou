The ambient three-sphere $S^3$ enters only through the closure construction, by way of two classical theorems.

By [Alexander's theorem](#prop:alexander-theorem) closure is surjective: every oriented link in $\mathbb{R}^3$ with at least one component is the closure of a braid. The theorem carries over to $S^3$, which is $\mathbb{R}^3$ with one point added.

By [Markov's theorem](#prop:markov-theorem) two braids have PL ambient isotopic closures exactly when they are related by the Markov moves.

The Markov trace itself is in general not invariant under both moves. Conjugation does not change it, but a stabilisation with a positive crossing multiplies it by $z_+ = \mathrm{tr}_M(\sigma_i)$, and one with a negative crossing by $z_- = \mathrm{tr}_M(\sigma_i^{-1})$. With $\mathrm{tr}_M(1) = 1$, the trace is invariant exactly when $z_+ = z_- = 1$. In the convention of [the Jones–Markov trace](#thm:jones-markov-trace) this happens only when $3 = 0$ in the ring and $q = -1$. The remedy is a factor for the exponent sum $w$ of the braid and one for its number $n$ of strands. For units $\lambda, \mu$ of the ring, the function
$$
  \beta \longmapsto \lambda^{w}\, \mu^{\,n-1}\, \mathrm{tr}_M(\beta)
$$
is unchanged by all Markov moves exactly when $\lambda\, z_+\, \mu = 1$ and $\lambda^{-1} z_-\, \mu = 1$. In the convention of [the Jones–Markov trace](#thm:jones-markov-trace), $z_+ = q^2/[2]_q$ and $z_- = z_+ - (q - q^{-1}) = q^{-2}/[2]_q$, so $\lambda = q^{-2}$ and $\mu = [2]_q$ satisfy both conditions.

Closure maps onto the links, and its fibres are exactly the classes of the Markov moves. So there is exactly one function on the links in $\mathbb{R}^3$ whose value on every closed braid is the normalised trace. This holds for every class function on the braid groups with two such stabilisation factors, over every commutative ring. No geometry enters its definition: the links in three-space can be replaced by the braids modulo the moves, and the two theorems say that nothing is lost.

The closure construction fixes this ambient $S^3$ independently of the gauge group, which enters only through the representation category. Whether the coincidence $\mathrm{SU}(2) \cong S^3$ is structural or incidental here remains open.
