Let $\Gamma$ be the vertex graph of the regular map $\{5,4\}$ of :refterm[Bring's surface]{#brings-surface}, with $V = 30$, $E = 60$ and $F = 24$, and let $\Gamma^{*}$ be its dual, with one vertex for each pentagon. The explicit spanning tree used for the first cohomology and for the non-abelian Stokes traversal is one instance of a **tree–cotree decomposition** \cite{eppstein2003}. Choose a spanning tree $T$ of $\Gamma$ ($V - 1 = 29$ edges) and a spanning tree $C$ of $\Gamma^{*}$ that uses none of the edges dual to $T$ ($F - 1 = 23$ edges). Exactly
$$
  E - (V - 1) - (F - 1) = 2 - \chi = 2g = 8
$$
edges remain, and their fundamental cycles give a basis of $H_1$. This matches the dimension of $H^1(\text{Bring}; \mathbb{R})$ proved in Lean.

By Kirchhoff's matrix-tree theorem \cite{biggs1993}, the number of spanning trees is the product of the nonzero Laplace eigenvalues divided by the number of vertices. For $\Gamma$, whose spectrum is given in [the discrete sunset](#prop:bring-discrete-sunset), this is
$$
  \tau(\Gamma) = \tfrac{1}{30}\, 2^{11}\, 4^{5}\, 5^{4}\, 6^{5}\, 7^{4} = 2^{25}\, 3^{4}\, 5^{3}\, 7^{4}.
$$
For the dual graph, which is $5$-regular with Laplace spectrum $\{0, (5 \mp \sqrt{5})^{6}, 4^{5}, 6^{5}, 10\}$, it is $\tau(\Gamma^{*}) = 2^{25}\, 3^{4}\, 5^{7}$. For a planar map the two counts agree, because $T \mapsto$ (the complement of $T$, dualised) is a bijection. At genus $4$ they differ, and the ratio is exactly
$$
  \frac{\tau(\Gamma)}{\tau(\Gamma^{*})} = \Bigl(\frac{7}{5}\Bigr)^{4}.
$$
The prime $7$ enters $\tau(\Gamma)$ only through the eigenvalue $7$ of $\Delta_\Gamma$ on the four-dimensional type $[2,1^3]^-$, and the dual spectrum has no counterpart. Whether this ratio has a cohomological meaning is an open question.
