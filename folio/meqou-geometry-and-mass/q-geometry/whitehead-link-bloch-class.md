*The link.* Let $L \subset S^3$ be the Whitehead link, drawn from its standard diagram with five crossings and the planar-diagram code
$$
  X[6,1,7,2]\;\, X[10,7,5,8]\;\, X[4,5,1,6]\;\, X[2,10,3,9]\;\, X[8,4,9,3] .
$$
"Drawn" means that $L$ runs along the diagram and that two strands make a half twist at each crossing.

*The four tetrahedra.* Let $T_0, \dots, T_3$ be tetrahedra with the vertices $0, 1, 2, 3$. Glue their faces in pairs by the affine maps that take the vertices in the given order:

| face | is glued to the face |
|---|---|
| $(1,2,3)$ of $T_0$ | $(0,2,3)$ of $T_2$ |
| $(0,2,3)$ of $T_0$ | $(1,2,3)$ of $T_1$ |
| $(0,1,3)$ of $T_0$ | $(2,0,1)$ of $T_2$ |
| $(0,1,2)$ of $T_0$ | $(3,0,1)$ of $T_3$ |
| $(0,2,3)$ of $T_1$ | $(0,3,2)$ of $T_3$ |
| $(0,1,3)$ of $T_1$ | $(0,3,1)$ of $T_2$ |
| $(0,1,2)$ of $T_1$ | $(0,2,1)$ of $T_3$ |
| $(1,2,3)$ of $T_2$ | $(1,3,2)$ of $T_3$ |

*Let $X$ be the glued space without the vertices. A tetrahedron of the shape $z$ has the parameters $z$ at the edges $01$ and $23$, $z' = 1/(1-z)$ at $02$ and $13$, and $z'' = 1 - 1/z$ at $03$ and $12$. Classes $[z]$ are taken in the [pre-Bloch group](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class); over a ring it has the same symbols and relations, for elements $z$ such that $z$ and $1-z$ are units, with one five-term relation for each admissible pair, and $[z] = 0$ for all other $z$.*

1. *(four tetrahedra) $S^3 \setminus L$ is homeomorphic to $X$.*

2. *(over a ring) Let $R$ be a nontrivial commutative ring, and let the shapes $z_0, \dots, z_3$ and all $1 - z_t$ be units of $R$. The tetrahedra cut a surface around each cusp into triangles. A closed normal curve on such a surface cuts off corners of the triangles, and each corner lies at an edge of a tetrahedron. The small curves around the end of an edge are included. Take the product of the parameters of the corners that the curve cuts off, with the exponent $1$ for a corner on one side of the curve and $-1$ for a corner on the other side. This product is $1$ for every closed curve if and only if $z_0 = z_1 = z_2 = z_3 = z$ with $z^2 + 1 = 0$. In this case the sum of the classes is $4[z]$, and it is in the Bloch group $\mathcal{B}(R)$.*

3. *(the geometric tetrahedra) $X$ has a complete hyperbolic structure of finite volume in which the four tetrahedra are ideal. In every complete hyperbolic structure in which they are ideal, all four have the shape $i$, with the dihedral angle $\pi/2$ at the edges $01$, $23$ and $\pi/4$ at the other edges. The sum of their classes is $4[i] \in \mathcal{B}(\mathbb{C})$.*

4. *(the volume) In the structure of item 3, the volumes of the four tetrahedra add up to the value of the Bloch--Wigner function on $4[i]$, which is $4\,D(i) = 4\,\mathrm{Cl}_2(\pi/2)$.*

*Here "complete" means that the space is a quotient of $\mathbb{H}^3$ by isometries, as in [the gluing criterion](#prop:gluing-criterion). The shape of an ideal tetrahedron with the dihedral angles $\alpha, \beta, \gamma$ at the edges $01$, $02$, $03$ is $\frac{\sin\beta}{\sin\gamma}\,e^{i\alpha}$.*

*Proof.* The idea is that the diagram gives the tetrahedra, and that the closed curves around the cusps leave only one choice of shapes.

*Item 1.* Put an ideal octahedron at each of the five crossings, between the two strands, and cut it into four tetrahedra. Then collapse the edges at one segment of the diagram. This flattens most of the twenty tetrahedra. Five are left. That they fill the complement of the link is shown as for [the figure-eight knot](#thm:figure-eight-complement). The link is the four lines over the corners of a sphere $P$ with four corners, in the layer $P \times [0,1]$ whose two ends are collapsed along curves. Without the link, this is the layer over $P$ without its corners, with both ends folded. The five tetrahedra fill it, one after the other: each lies on two adjacent triangles of a triangulation of $P$ and replaces their common edge by the other diagonal of the quadrilateral. Three of the five lie around one edge. A [2--3 move](#thm:two-three-move) replaces these three by two, and it does not change the space. The result is the gluing of the table.

*Item 2.* Suppose that the product is $1$ for every closed curve. Two short curves pass through two corners each. They say $z_1' = z_3'$ and $z_0' = z_2'$, so $z_2 = z_0$ and $z_3 = z_1$. Write $a = z_0$, $b = z_1$ and $s = ab$. Two curves with three corners say $a''\,b' = a$ and $a'\,b'' = b$. After clearing the denominators these are
$$
  a s = a^2 - a + 1, \qquad b s = b^2 - b + 1 .
$$
A curve around an edge with four corners says $z_0 z_1 z_2 z_3 = s^2 = 1$. From the first equation, $(s-1)\,a = (a-1)^2$ is a unit, so $s - 1$ is a unit. Since $(s-1)(s+1) = 0$, we get $s = -1$. The first equation is now $a^2 = -1$, and $b = s/a = -a^{-1} = a$.

Conversely, let all shapes be $z$ with $z^2 = -1$, and put $w = 1 + z$. Then $z' = z/w$ and $z'' = w$, so every parameter is a product of powers of $z$ and $w$. One can give each side of each triangle around the cusps a value, a product of powers of $z$ and $w$, with this property: when a curve enters a triangle through the side $a$ and leaves it through the side $b$, the value at the side glued to $b$ is the value at $a$ times the parameter of the corner, with the exponent $\pm 1$ of the curve. This is a finite table, and it uses only $z^4 = 1$. The values at two glued sides need not be equal. They cannot all be equal, because the three parameters of a triangle have the product $z z' z'' = -1$. Along a closed curve the values return to the first one, so the product is $1$.

The sum of the classes is then $4[z]$. Its boundary is $4\,(z \wedge (1-z)) = z^4 \wedge (1-z) = 1 \wedge (1 - z) = 0$, so it is in the Bloch group.

*Item 3.* For the shape $i$ the product along every closed curve is $1$ by item 2. In particular this holds for the small curves around the edges. The space $X$ is connected, all pairings reverse the orientation, and there are four edges, as many as tetrahedra, where $4$, $6$, $6$ and $8$ corners meet. The [gluing criterion](#prop:gluing-criterion) then gives the complete structure of finite volume. Now take any complete structure in which the four tetrahedra are ideal. Its covering by $\mathbb{H}^3$ lets us lift the tetrahedra, and a closed curve around a cusp gives an isometry that fixes the ideal point at $\infty$. On the boundary plane it acts as $w \mapsto aw + b$, where $a$ is the product along the curve, up to inversion. This isometry belongs to the covering. If $|a| = 1$ and $a \neq 1$, it would fix a line of $\mathbb{H}^3$, and a map of a covering to itself that is not the identity has no fixed point. If $|a| \neq 1$, its powers would carry points far up in a tetrahedron into one compact set, but such points leave every compact set of $X$. So $a = 1$ for every closed curve. By item 2 all four shapes are the same root of $z^2 + 1$. A shape has the argument $\alpha$ with $0 < \alpha < \pi$, so it is $i$ and not $-i$. Then $\alpha = \pi/2$ and $\sin\beta = \sin\gamma$ with $\beta + \gamma = \pi/2$, so $\beta = \gamma = \pi/4$.

*Item 4.* [The volume of an ideal tetrahedron](#thm:ideal-tetrahedron-volume) of the shape $z$ is $D(z)$, and $D(i) = \mathrm{Cl}_2(\pi/2)$. The function $D$ is additive on classes. $\square$

**Remark (not part of the proved statement).** The four tetrahedra together form the regular ideal octahedron, since they meet around one edge with the angle $\pi/2$ each. This is the octahedron from which Thurston builds this manifold \cite{thurston1978}. The Bloch class of a hyperbolic manifold is studied in general in \cite{neumann-yang1999}.
