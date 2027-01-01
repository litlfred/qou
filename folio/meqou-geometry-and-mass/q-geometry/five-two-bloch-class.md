*Let $T_0$, $T_1$ and $T_2$ be the three tetrahedra of [the complement of the knot $5_2$](#thm:five-two-complement), with the face pairings given there, and let $X$ be the glued space without the vertices. A tetrahedron of the shape $z$ has the parameters $z$ at the edges $01$ and $23$, $z' = 1/(1-z)$ at $02$ and $13$, and $z'' = 1 - 1/z$ at $03$ and $12$. Classes $[z]$ are taken in the [pre-Bloch group over a ring](#meqou-foundations:prop:pre-archimedean-five-two-bloch-class).*

1. *(over a ring) Let $R$ be a nontrivial commutative ring, and let the shapes $z_0, z_1, z_2$ and all $1 - z_t$ be units of $R$. The tetrahedra cut a surface around the cusp into triangles. A closed normal curve on this surface cuts off corners of the triangles, and each corner lies at an edge of a tetrahedron. The small curves around the end of an edge are included. Take the product of the parameters of the corners that the curve cuts off, with the exponent $1$ for a corner on one side of the curve and $-1$ for a corner on the other side. This product is $1$ for every closed curve if and only if $z_0 = z_1 = z_2 = y$ with*
$$
  y^3 - 2y^2 + 3y - 1 = 0 .
$$
*In this case the sum of the classes is $3[y]$, and it is in the Bloch group $\mathcal{B}(R)$.*

2. *(the geometric tetrahedra) Now let $y \in \mathbb{C}$ be the root of this cubic with $\operatorname{Im} y > 0$. The complement of the knot $5_2$ is homeomorphic to $X$, and $X$ has a complete hyperbolic structure of finite volume in which the three tetrahedra are ideal. In every complete hyperbolic structure in which they are ideal, all three have the shape $y$, and the sum of their classes is $3[y] \in \mathcal{B}(\mathbb{C})$.*

3. *(the volume) In the structure of item 2, the volumes of the three tetrahedra add up to the value of the Bloch--Wigner function on $3[y]$, which is $3\,D(y)$.*

*Here "complete" means that the space is a quotient of $\mathbb{H}^3$ by isometries, as in [the gluing criterion](#prop:gluing-criterion). The shape of an ideal tetrahedron with the dihedral angles $\alpha, \beta, \gamma$ at the edges $01$, $02$, $03$ is $\frac{\sin\beta}{\sin\gamma}\,e^{i\alpha}$.*

*Proof.* The idea is that two short curves make the three shapes equal, and a third curve gives the cubic.

*Item 1.* Suppose that the product is $1$ for every closed curve. Two curves pass through two corners each. They say $z_0 = z_1$ and $z_1 = z_2$. Call the common shape $y$. A curve through three corners says $z_0''\,z_1'' = z_2'$, that is,
$$
  \Big(1 - \frac1y\Big)^2 = \frac{1}{1-y} .
$$
After clearing the denominators this is $(1-y)^3 = y^2$, which is the cubic.

Conversely, let all shapes be a root $y$ of the cubic, and put $\varepsilon = y^2 - y + 1$. Then $\varepsilon^3 = y$ and $\varepsilon^2 = 1 - y$, by [the algebra of the $5_2$ class](#meqou-foundations:prop:pre-archimedean-five-two-bloch-class). So $\varepsilon$ is a unit, and the three parameters are $\varepsilon^3$, $\varepsilon^{-2}$ and $-\varepsilon^{-1}$. A curve crosses the sides of the triangles. One can give each side a sign and a power of $\varepsilon$ so that the parameter of a corner is always the quotient of the values at the two sides of the corner, and glued sides have the same value. This is a finite table. Along a closed curve the quotients cancel, so the product is $1$. The class $[y]$ is in the Bloch group because $y$ and $1 - y$ are powers of one unit.

*Item 2.* The homeomorphism and the structure come from [the theorem on the three tetrahedra](#thm:five-two-complement). Now take any complete structure in which the three tetrahedra are ideal. As in [the proof for the figure-eight knot](#cor:figure-eight-bloch-class), the isometry of $\mathbb{H}^3$ along a closed curve around the cusp is a translation of the boundary plane, so the product along the curve is $1$. By item 1 the three shapes are one root of the cubic. The cubic has real coefficients, and one of its roots is $y$. So its other roots are $\bar y$ and the real number $2 - y - \bar y$. A shape has a positive imaginary part, so it is $y$.

*Item 3.* [The volume of an ideal tetrahedron](#thm:ideal-tetrahedron-volume) of the shape $z$ is $D(z)$, and $D$ is additive on classes. $\square$

**Remark (not part of the proved statement).** The argument is the one for the [figure-eight knot](#cor:figure-eight-bloch-class), with one difference. Over $\mathbb{C}$, the shape $\zeta$ of the figure-eight knot and $1 - \zeta$ are powers of a root of unity. Here $y$ and $1-y$ are powers of $\varepsilon$, and $\varepsilon$ is not a root of unity. Bloch classes of hyperbolic manifolds are studied in general in \cite{neumann-yang1999}, and the gluing equations go back to \cite{thurston1978}.
