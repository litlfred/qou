*Let $R$ be a commutative ring with $2 = 0$. Triangulate each pentagon of the Bring map $\{5,4\}$ by the fan of diagonals from its least vertex, where the vertices are ordered by their least dart. This gives an ordered simplicial complex with $72$ triangles and $108$ edges. For cellular $1$-cocycles $z, w$ of the map, give each edge of the triangulation the value of $z$ summed along the corresponding arc of the face boundary, and put*

$$
  \langle z \smile w, [\mathrm{Bring}]\rangle \;=\; \sum_{\text{triangles } a < b < c} z(ab)\, w(bc).
$$

*Then, with $z_{a,j}$ and $w_{b,k}$ the periods of $z$ and $w$ over the eight cycles of [the period isomorphism](#prop:bring-h1-mod-two),*

$$
  \langle z \smile w, [\mathrm{Bring}]\rangle \;=\; \sum_{a \ne b}\ \sum_{j \ne k} z_{a,j}\, w_{b,k}.
$$

The right side depends only on the classes of $z$ and $w$, so the cup form is well defined on $H^1(\mathrm{Bring}; R)$. In period coordinates its matrix is $\begin{pmatrix} 0 & J - I \\ J - I & 0\end{pmatrix}$, where $J$ is the $4 \times 4$ all-ones matrix. Since $(J - I)^2 = 2J + I = I$ when $2 = 0$, the matrix is its own inverse, so the form is nondegenerate. The triangle sum is the simplicial cup product of $1$-cochains on an ordered complex, evaluated on the mod-$2$ fundamental class [@hatcher2002, §3.2]. By Poincaré duality [@hatcher2002, §3.3] it is the mod-$2$ intersection form, and because its matrix is its own inverse, the intersection matrix of the eight cycles $c_{a,j}$ is the same matrix.
