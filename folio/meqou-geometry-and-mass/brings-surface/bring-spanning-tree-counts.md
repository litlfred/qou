*Let $\Gamma$ be the vertex graph of the regular map $\{5,4\}$ on Bring's surface (30 vertices, each of degree 4, 60 edges), and $\Gamma^*$ the graph of the dual map $\{4,5\}$ (24 pentagons, two pentagons adjacent when they share an edge). Write $\tau(G)$ for the number of spanning trees of a graph $G$, that is, subgraphs that are trees and contain every vertex. Then*

$$
  \tau(\Gamma) = 2^{25}\, 3^{4}\, 5^{3}\, 7^{4}, \qquad \tau(\Gamma^*) = 2^{25}\, 3^{4}\, 5^{7}, \qquad 5^4\,\tau(\Gamma) = 7^4\,\tau(\Gamma^*).
$$

Spanning trees of a map and of its dual are tied together by the tree–cotree decomposition: on a surface of genus $g$, the complement of a spanning tree of $\Gamma$ contains a spanning tree of $\Gamma^*$ together with $2g$ further edges (see [the tree-cotree remark](#rem:bring-tree-cotree)). On the sphere the two counts would be equal; on Bring's genus-4 surface they differ, by exactly the factor $(7/5)^4$. The count of spanning trees is also the determinant of the reduced Laplacian (Kirchhoff), which is how it is computed here [@biggs1993, Ch. 6].
