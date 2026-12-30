The orientation-preserving symmetries of :refterm[Bring's surface]{#meqou-foundations:brings-surface} form $S_5$, which acts on the vertex graph in [the discrete sunset](#prop:bring-discrete-sunset). With the orientation-reversing ones the group has order $240$. Cook \cite{cook2021} presents it as
$$
  \langle r, s, t \mid r^{5} = s^{2} = t^{2} = (rt)^{2} = (st)^{2} = (rs)^{4} = (s r^{3} s r^{2})^{2} = e \rangle,
$$
with $r$ the rotation of order $5$ about the centre of a pentagon, $s$ the rotation of order $2$ at a vertex, and $t$ the reflection in the real line, and identifies it as $C_2 \times S_5$. Concretely, the elements
$$
  r = \bigl((0\,1\,2\,3\,4),\, 1\bigr), \qquad s = \bigl((3\,4),\, 1\bigr), \qquad t = \bigl((0\,2)(3\,4),\, -1\bigr)
$$
of $S_5 \times C_2$ satisfy all seven relations, and the $S_5$-parts of $r$ and $s$ generate $S_5$. Since $t$ has nontrivial $C_2$-part, the three elements generate $S_5 \times C_2$, so the presented group maps onto it. Cook's coset enumeration gives the presented group order $240$, and then the map is an isomorphism.

The group has $14$ conjugacy classes, and all its characters are integer-valued. Its irreducible degrees are
$$
  1, 1, 1, 1, \; 4, 4, 4, 4, \; 5, 5, 5, 5, \; 6, 6, \qquad \textstyle\sum d^{2} = 240,
$$
and the character table satisfies the row orthogonality relations $\sum_{k} |C_k|\, \chi_i(C_k)\, \chi_j(C_k) = 240\, \delta_{ij}$. Every eigenspace of an invariant Laplacian on the surface or on the map is a representation of this group, so its dimension is a sum of these degrees. In the combinatorial spectra of the map, the vertex Laplacian has eigenspaces of dimension $1, 11, 5, 4, 5, 4$ and the face Laplacian of dimension $1, 5, 5, 1, 6, 6$ ([the tree–cotree remark](#rem:bring-tree-cotree)). The eigenvalue $2$ on vertices, of dimension $11 = 5 + 6$, is the only one that is not a single irreducible of $S_5$. Cook's numerical multiplicities $4$, $5$ and $6$ for the hyperbolic Laplacian are each a single degree. That last comparison reads numerical data and is not a theorem.
