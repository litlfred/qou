The three rhombi are easy to draw and to cut along, so the first step brings the braid into this form. The second step cuts the complement into two octahedra. The last two put these into $\mathbb{H}^3$, once by symmetry and once by matrices.

**Step 1: the rings.** Each $R_i$ is a convex curve around the origin in the plane $x_i = 0$. The line $\ell$ through the origin and $(1,1,1)$ meets this plane only in the origin, so $R_i$ runs once around $\ell$, always in the same sense. The three rhombi are therefore a closed braid on three strands with the axis $\ell$. The rotation $x_i \mapsto x_{i+1}$ about $\ell$ permutes them, so the braid is the cube of its part in one third of a turn. Project along $\ell$ and number the strands by their distance from $\ell$. In one third of a turn there are four crossings, and they give the word
$$
  \sigma_1\,\sigma_0^{-1}\sigma_1^{-1}\sigma_0
$$
or its mirror image. By the braid relation $\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^{-1}\sigma_1^{-1}\sigma_0$ the word is $\sigma_0^{-1}(\sigma_1^{-1}\sigma_0)\,\sigma_0$. So the whole braid is conjugate to $(\sigma_1^{-1}\sigma_0)^3$, and this to $(\sigma_0\sigma_1^{-1})^3$. The mirror image is no exception: conjugation by $\Delta = \sigma_0\sigma_1\sigma_0$ exchanges $\sigma_0$ and $\sigma_1$, so $(\sigma_0^{-1}\sigma_1)^3$ is conjugate to $(\sigma_1^{-1}\sigma_0)^3$ as well. Conjugate braids have isotopic closures. This proves item 1, and from now on $L = R_0 \cup R_1 \cup R_2$.

The Lean proof does not use braid words here. It changes the closed polygon of the braid into the rhombi by $83$ moves, each of which pushes an edge across a triangle that the rest of the link does not meet.

**Step 2: two octahedra.** The coordinate planes cut $S^3 = \mathbb{R}^3 \cup \{\infty\}$ into eight octants $K_\varepsilon$, one for each choice of signs. Each is a ball, bounded by three quarter-planes that meet along three half-axes. The rhombus $R_i$ crosses the half-axes of the coordinate $x_{i+1}$ at the distance $\frac12$ from the origin and those of $x_{i+2}$ at the distance $2$. So every half-axis of the coordinate $x_j$ meets $L$ in two points: at the distance $\frac12$ in a point of $R_{j-1}$ and at the distance $2$ in a point of $R_{j+1}$. Call the segment between them $s_j^{\pm}$, with the sign of $x_j$.

*The cut.* On the boundary of $K_\varepsilon$ there are three arcs of $L$, one in each quarter-plane, and three of the segments $s_j^\pm$. The arc of $R_i$ runs from the inner end of the segment of $x_{i+1}$ to the outer end of the segment of $x_{i+2}$. So arcs and segments alternate and form a hexagon, which separates $0$ from $\infty$. Span it by a disc $D_\varepsilon$ in $K_\varepsilon$. Now cut $S^3$ open along the eight discs, so that each disc has two copies, one on each side of the cut. Let $B$ be the cut-open part that contains $0$, and $B'$ the one that contains $\infty$. Four discs meet along each segment $s_j^\pm$, one in each octant around it. They divide a neighbourhood of the segment into four wedges, which belong in turn to $B$ and to $B'$. The two wedges of $B$ lie around the quarter-planes that contain $s_j^\pm$ and a half-axis of $x_{j+2}$, and those of $B'$ around the quarter-planes that contain $s_j^\pm$ and a half-axis of $x_{j+1}$. So after the cut each segment occurs twice on the boundary of $B$ and twice on the boundary of $B'$.

*The part at the origin.* In $K_\varepsilon$ this part is a ball, bounded by $D_\varepsilon$ and by a piece of each quarter-plane. The piece in the quarter-plane of $R_i$ is bounded by the arc of $R_i$, by the half-axis of $x_{i+1}$ up to the distance $\frac12$, and by the half-axis of $x_{i+2}$ up to the distance $2$, which ends with the segment of $x_{i+2}$. Shrink each arc to a point, and call the arc of $R_i$ the vertex $\varepsilon_{i+1}e_{i+1}$, after the half-axis that it meets at the distance $\frac12$. Now the piece is a triangle with the vertices $0$, $\varepsilon_{i+1}e_{i+1}$ and $\varepsilon_{i+2}e_{i+2}$, and the segment of $x_{i+2}$ is the edge that joins the last two. The part of $K_\varepsilon$ is the tetrahedron spanned by $0$ and by the face $\varepsilon$ of the octahedron, and $D_\varepsilon$ is this face. The eight tetrahedra around $0$ form the octahedron $O$. Two arcs of $R_i$ that meet at the distance $\frac12$ give the same vertex. Two arcs of $R_i$ that meet at the distance $2$ give the vertices $e_{i+1}$ and $-e_{i+1}$, and the cut has separated them, since they lie on different copies of the segment that ends there. So the ring $R_i$ gives two vertices. Removing the arcs, or shrinking them to points and removing the points, gives the same space. So $B$ without $L$ is $O$ without its vertices, and $s_j^\pm$ is two of its edges, from $\pm e_j$ to $e_{j+2}$ and to $-e_{j+2}$.

*The part at infinity.* Here the pieces of the quarter-planes contain the half-axes of $x_{i+2}$ from the distance $2$ on, and those of $x_{i+1}$ from the distance $\frac12$ on. So the arc of $R_i$ becomes the vertex $\varepsilon_{i+2}e_{i+2}$ of an octahedron $O'$ with the centre $\infty$, and $B'$ without $L$ is $O'$ without its vertices. This time the arcs of $R_i$ that meet at the distance $2$ give the same vertex, and those that meet at the distance $\frac12$ give $e_{i+2}$ and $-e_{i+2}$. The segment $s_j^\pm$ is the two edges of $O'$ from $\pm e_j$ to $e_{j+1}$ and to $-e_{j+1}$.

*The gluing.* The disc $D_\varepsilon$ is the face $\varepsilon$ of $O$ and of $O'$, and the arc of $R_i$ is the vertex $\varepsilon_{i+1}e_{i+1}$ of the first and $\varepsilon_{i+2}e_{i+2}$ of the second. This is the gluing of the statement. Two gluings of triangles that agree at the vertices and take edges to edges differ by an isotopy, so the maps can be taken to be affine. This proves item 2.

**Step 3: the hyperbolic structure.** Let $O$ and $O'$ be regular ideal octahedra in $\mathbb{H}^3$. Their dihedral angles are $\pi/2$. At the vertices of such an octahedron there are six horospheres that are permuted by its symmetries and such that those at the ends of an edge touch each other. Glue the faces by the isometries that take the vertices as in the statement.

- *The edges.* By step 2 the segment $s_j^\pm$ is two edges of $O$ and two edges of $O'$. This gives six edges in $X$, and four dihedral angles $\pi/2$ meet at each, with the sum $2\pi$. The isometry between two faces takes the touching points of the horospheres on the edges to touching points, since an ideal triangle has only one triple of horospheres that touch each other. So going once around an edge moves no point of the edge.
- *The cusps.* The same remark shows that the isometries match the horospheres. So their pieces fit together to closed surfaces around the missing vertices, with a flat metric, and the parts of $X$ outside of them are compact. A hyperbolic structure with such horospheres is complete.

So the structure exists and is complete. A regular ideal octahedron, cut along an axis, is four ideal tetrahedra of the shape $i$, each of the [volume](#meqou-geometry-and-mass:thm:ideal-tetrahedron-volume) $D(i) = G$. The sum over both octahedra is $8G$.

**Step 4: the group.** Put the vertices of the octahedra at the following points of $\mathbb{Q}(i) \cup \{\infty\}$.

| | $e_0$ | $-e_0$ | $e_1$ | $-e_1$ | $e_2$ | $-e_2$ |
|---|---|---|---|---|---|---|
| $O$ | $1$ | $-1$ | $0$ | $\infty$ | $i$ | $-i$ |
| $O'$ | $i$ | $2+i$ | $1+2i$ | $1$ | $\infty$ | $1+i$ |

Both are regular, and the translation by $1 + i$ carries the first set of points to the second. Let $A$, $B$, $C$ be the generators of $\Gamma$ from [the tiling by two octahedra](#meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume),
$$
A = \begin{pmatrix} 2 & -i \\ -i & 0 \end{pmatrix}, \qquad
B = \begin{pmatrix} 1-i & i \\ -i & 1+i \end{pmatrix}, \qquad
C = \begin{pmatrix} 1 & -2 \\ 0 & 1 \end{pmatrix} .
$$
The following matrices $g_\varepsilon$ carry the face $\varepsilon$ of $O$ to the face $\varepsilon$ of $O'$, with the vertices as in the statement.

| $\varepsilon$ | $+{+}+$ | $+{+}-$ | $+{-}+$ | $+{-}-$ | $-{+}+$ | $-{+}-$ | $-{-}+$ | $-{-}-$ |
|---|---|---|---|---|---|---|---|---|
| $g_\varepsilon$ | $A$ | $AB$ | $1$ | $B$ | $C^{-1}A$ | $ABA^{-1}C^{-1}A$ | $C^{-1}$ | $BC^{-1}$ |

For example, $A(z) = (2z - i)/(-iz)$ takes $1, 0, i$ to $1 + 2i, \infty, i$. The two octahedra lie on different sides of their common face $1, \infty, i$, for which the matrix is $1$. The matrices generate $\Gamma$, since $A$, $B$ and $C^{-1}$ are among them.

These are the pairings of step 3, so the angles around each edge add up to $2\pi$ and the horospheres match. In $\mathrm{SL}(2, \mathbb{Z}[i])$ the product around each edge is the identity matrix, not only up to sign. To see this, change the sign of $e_m$ in $\varepsilon$ to get $\varepsilon'$, change the sign of $e_{m+1}$ to get $\varepsilon''$, and change both to get $\varepsilon'''$. Then
$$
  g_\varepsilon^{-1}\, g_{\varepsilon''}\, g_{\varepsilon'''}^{-1}\, g_{\varepsilon'} = 1 .
$$
There are six such relations, one for each edge: $m$ is one of three indices, and the third sign is free. So the conditions of Poincaré's theorem hold. The images of $O$ and $O'$ under $\Gamma$ tile $\mathbb{H}^3$. Mapping a point of $\mathbb{H}^3$ to the point of $O$ or $O'$ in its orbit is a quotient map onto $X$, which by step 2 is $S^3 \setminus L$, and its fibres are the orbits. The two octahedra form a fundamental domain, so the volume of $\mathbb{H}^3/\Gamma$ is $8G$.

*Another tiling.* The octahedra in [the first tiling](#meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume) stand over squares of side $1$, those here over squares of side $\sqrt2$. Both pairs are fundamental domains of the same group $\Gamma$, but only the pair here is glued as the octahedra of step 2. ∎
