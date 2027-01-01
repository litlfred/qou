**From solved equations to a hyperbolic structure**

Thurston's gluing equations decide by finitely many products whether ideal tetrahedra fit together to a hyperbolic space, and whether this space is complete.

*The setting.* Let $X$ be the space glued from $n$ tetrahedra without their vertices, by pairing all their faces so that orientations are reversed. Let $X$ be connected, and let $X$ have $n$ edges, as many as tetrahedra. Cutting off the vertices of the tetrahedra leaves $4n$ triangles. They are glued to closed surfaces, the *vertex links* of $X$, with $6n$ sides and two vertices on every edge of $X$. So their Euler characteristic is $2n - 6n + 4n = 0$, and the condition on the number of edges holds when all vertex links are tori.

Give the $i$-th tetrahedron a shape $z_i \in \mathbb{C}$ with $\operatorname{Im} z_i > 0$. Its three pairs of opposite edges have the parameters $z_i$, $z_i' = 1/(1 - z_i)$ and $z_i'' = (z_i - 1)/z_i$, in the order in which the orientation gives them: the triangle at a vertex is similar to the triangle $0, 1, z_i$, with the parameters $z_i$, $z_i'$, $z_i''$ at the corners $0$, $1$, $z_i$. A corner of a triangle in a vertex link lies on an edge of a tetrahedron, and it has the parameter of this edge.

A *closed normal curve* in a vertex link runs through its triangles. It enters and leaves each triangle through different sides, so it cuts off one corner, on its left or on its right. Let $H'(c)$ be the product along the curve $c$ of the parameters of the corners on its left and of the inverses of the parameters of the corners on its right. Let $H(c)$ be the sum along $c$ of the logarithms of the parameters, with the sign $+$ on the left and $-$ on the right, where $\log w = \log|w| + i \arg w$ with $0 < \arg w < \pi$. A set of closed normal curves *spans* if the class of every closed normal curve in the first homology of the vertex links is an integer combination of their classes.

A *hyperbolic structure* on $X$ is an atlas of charts to $\mathbb{H}^3$ whose changes of charts are restrictions of isometries. It is *complete* if $X$ is a quotient of $\mathbb{H}^3$: there is a covering $\mathbb{H}^3 \to X$ which is an isometry in the charts and whose fibres are the orbits of a group of isometries.

*Suppose that for every edge of $X$ the product of the parameters around this edge is $1$. Then:*

1. *(the angles) The arguments of the parameters around every edge have the sum $2\pi$, and not a larger multiple of $2\pi$. So the sum of the logarithms is $2\pi i$.*
2. *(the structure) $X$ has a hyperbolic structure in whose charts the $i$-th simplex is an ideal tetrahedron with the dihedral angles $\arg z_i$, $\arg z_i'$, $\arg z_i''$.*
3. *(completeness, by products) Let $S$ be a set of closed normal curves that spans. This structure is complete if and only if $H'(c) = 1$ for all $c \in S$. If it is complete, its volume is finite: a set of finite volume in $\mathbb{H}^3$ is mapped onto $X$ by the covering.*
4. *(completeness, by logarithms) It is complete if and only if there are two simple closed normal curves in every vertex link with $H = 0$, such that all these curves together span. Let $S$ be a set of simple closed normal curves that spans, none of them zero in the homology. The structure is complete if and only if $H(c) = 0$ for all $c \in S$.*
5. *(an example) Let three tetrahedra be glued as in the triangulation `m015` of the [complement of the knot $5_2$](#thm:five-two-complement), and let all three have the shape $y$ with $y^3 - 2y^2 + 3y - 1 = 0$ and $\operatorname{Im} y > 0$. The products around the three edges are*
$$
  y^2\, y'\, (y'')^4, \qquad y^2\, (y')^2 (y'')^2, \qquad y^2\, (y')^3,
$$
*all three are $1$, and the structure is complete, with finite volume.*

Items 2 and 4 are Proposition 2.5 of Futer and Guéritaud \cite{futer-gueritaud-angled}. Items 2 and 3, with two curves for each torus that generate its homology, are Proposition 14.1.7 and Corollary 14.1.6 of Martelli \cite{martelli2016}. The criterion goes back to Thurston \cite{thurston1978}. In both sources the angle sum $2\pi$ is a condition that has to be checked besides the products. Item 1 shows that it follows from them.

**What this is used for.** An equation between products of shapes can be decided by exact arithmetic in the field that the shapes generate. After that, the only thing left to know about the shapes is that their imaginary parts are positive. This cannot be left out: [the flat solution on the trefoil's triangulation](#thm:gluing-equations-do-not-detect-hyperbolicity) satisfies all the equations and gives no hyperbolic structure.

**Scope.** The criterion is one way only. If the equations of a triangulation have no solution with positive imaginary parts, the space can still be hyperbolic, with another triangulation. That every complete structure is complete as a metric space, and conversely, is the theorem of Killing and Hopf. It is not used.
