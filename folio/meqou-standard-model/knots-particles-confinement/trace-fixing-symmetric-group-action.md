Let $R \neq 0$ be a commutative ring, $q \in R$ a unit and $z \in R$. Let $H_n(q)$ be the Hecke algebra over $R$ on $n$ strands and $\mathrm{tr}_M$ its [Markov trace](#meqou-geometry-and-mass:prop:markov-trace-hecke-functional) with $\mathrm{tr}_M(1) = 1$ and parameter $z$.

1. Let a finite group $G$ act on $H_n(q)$ by $R$-linear maps that do not change $\mathrm{tr}_M$. Then

$$
  \sum_{g \in G} \mathrm{tr}_M(g \cdot x) = |G|\; \mathrm{tr}_M(x) \qquad \text{for all } x \in H_n(q).
$$

2. For every $k$ with $k + 1 \le n!$ the symmetric group $S_k$ has a faithful action of this kind, and it also fixes $1$.

In particular $S_5$ acts in this way on $H_n(q)$ for every $n \ge 3$, with the factor $|S_5| = 120$ in item 1. But $S_4$ acts there as well, with the factor $24$, and so does $S_k$ for every other $k < n!$, with the factor $k!$. So the existence of a faithful action that fixes the trace does not distinguish $S_5$, the automorphism group of Bring's surface, from the other symmetric groups.

The action in item 2 is by linear maps. Actions by algebra automorphisms that fix the trace come from units: if $G$ maps to the group of units of $H_n(q)$, then conjugation gives such an action, because $\mathrm{tr}_M(u x u^{-1}) = \mathrm{tr}_M(x)$.
