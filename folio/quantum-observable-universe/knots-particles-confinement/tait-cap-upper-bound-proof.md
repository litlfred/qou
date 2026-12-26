*Part 1.* The bound is the minimum of two separate bounds, so it suffices to prove each.

The colour bound rests on one counting fact: a *matching*, a set $M$ of pairwise disjoint two-element subsets of an $A$-element set, has $2|M| \le A$. Indeed the edges of $M$ are disjoint, so their union has exactly $2|M|$ elements, and that union sits inside the vertex set, which has $A$ elements. Since $|M|$ is an integer, $2|M| \le A$ is the same as $|M| \le \lfloor A/2 \rfloor$.

Properness says exactly that each colour class $E_k = \{ e \in E : c(e) = k \}$ is a matching: two distinct edges with the same colour are disjoint. The three classes partition $E$, so
$$
  |E| = |E_0| + |E_1| + |E_2| \le 3\lfloor A/2 \rfloor .
$$

The pair bound uses only that every edge is a two-element subset of the vertex set: $E$ is contained in the set of all such subsets, which has $\binom{A}{2}$ elements. Combining the two bounds gives $|E| \le \min\bigl(\binom{A}{2}, 3\lfloor A/2 \rfloor\bigr) = n_{\mathrm{Tait}}(A)$.

*Part 2* is a direct check of the finite witnesses. In $K_4$ on $\{0,1,2,3\}$ the three perfect matchings $\{01, 23\}$, $\{02, 13\}$, $\{03, 12\}$ are disjoint, cover all $\binom{4}{2} = 6$ edges, and colouring each edge by its matching is proper because each colour class is one of the three perfect matchings, so two distinct edges of the same colour are disjoint. Adding an isolated vertex changes neither the edges nor the colouring, and $n_{\mathrm{Tait}}(5) = \min(10, 6) = 6$. For the bipartite circulant on $2m$ vertices, the edges of colour $k$ are $a_i b_{i+k}$, $i = 0, \ldots, m-1$; as $i$ runs over $\mathbb{Z}/m$ so does $i + k$, so each colour class is a perfect matching. For $m \ge 3$ the shifts $k = 0, 1, 2$ are distinct modulo $m$, so the classes are disjoint and there are $3m$ edges in all, which equals $3\lfloor 2m/2 \rfloor = n_{\mathrm{Tait}}(2m)$ because $\binom{2m}{2} = m(2m-1) \ge 3m$ for $m \ge 2$. The formal proof confirms each of the five witnesses by exhaustive evaluation.
