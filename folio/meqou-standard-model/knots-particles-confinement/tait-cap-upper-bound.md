Let $A \in \mathbb{N}$ and let $n_{\mathrm{Tait}}(A) = \min\bigl(\binom{A}{2},\, 3\lfloor A/2 \rfloor\bigr)$ be the bond cap of Proposition \ref{prop:collision-fusion-bond-gaps}. Let $E$ be a set of two-element subsets of $\{0, \ldots, A-1\}$, that is, the edge set of a simple graph on $A$ vertices, and let $c : E \to \{0, 1, 2\}$ be a *proper* colouring: two distinct edges of the same colour share no vertex.

1. *(Upper bound.)* $|E| \le n_{\mathrm{Tait}}(A)$. More precisely, each colour class has at most $\lfloor A/2 \rfloor$ edges, so $|E| \le 3\lfloor A/2 \rfloor$, and independently $|E| \le \binom{A}{2}$.
2. *(Attainment.)* For every $A$ there is a properly $3$-edge-coloured simple graph on $A$ vertices with exactly $n_{\mathrm{Tait}}(A)$ edges.

So $n_{\mathrm{Tait}}(A)$ is the maximal number of edges of such a graph. For $A = 1, \ldots, 12$ it is $0, 1, 3, 6, 6, 9, 9, 12, 12, 15, 15, 18$.

A graph that attains the maximum can be built from copies of the complete graph $K_4$, which is the union of three perfect matchings and has six edges, beside one graph on at most seven vertices.
