*Volume 0 core:* The ring-theoretic and combinatorial statement below is proved in full particle-free generality in [the rephasing quartet obstruction for unitary matrices](#meqou-foundations:prop:unitary-rephasing-quartet-obstruction); this block records its Standard Model specialisation.

*Let $R$ be a commutative ring with an involution $x \mapsto \bar x$, and let $V = (V_{ij})$ be an $n \times n$ matrix over $R$. A rephasing of $V$ is a matrix $W_{ij} = a_i V_{ij} b_j$ with $a_i \bar a_i = 1$ and $b_j \bar b_j = 1$. Call $V$ unitary when $\sum_j V_{ij}\overline{V_{kj}} = \delta_{ik}$, and call an element $x$ real when $\bar x = x$. For rows $i, k$ and columns $j, l$ put*

$$
  Q_{ik;jl}(V) \;=\; V_{ij}\,V_{kl}\,\overline{V_{il}}\,\overline{V_{kj}} .
$$

1. *$Q_{ik;jl}(W) = Q_{ik;jl}(V)$ for every rephasing $W$ of $V$. If the entries of $W$ are real, so are all $Q_{ik;jl}(W)$. If $n \le 2$ and $V$ is unitary, then all $Q_{ik;jl}(V)$ are real.*
2. *Suppose $w, r \in R$ satisfy $1 + w + w^2 = 0$, $\bar w = w^2 \neq w$ and $3 r \bar r = 1$. Then for every $n \ge 3$ there is a unitary $n \times n$ matrix over $R$ that has no rephasing with real entries.*
3. *Over $\mathbb{C}$, every unitary $n \times n$ matrix has a rephasing with real entries if and only if $n \le 2$.*

This is the mathematics behind the observation of Kobayashi and Maskawa \cite{kobayashi-maskawa1973} that a mixing matrix can violate CP only from three generations on. The matrix $V$ relates the mass basis of the up quarks to that of the down quarks, the $a_i$ and $b_j$ are the free phases of the quark fields, and $n$ is the number of generations.
