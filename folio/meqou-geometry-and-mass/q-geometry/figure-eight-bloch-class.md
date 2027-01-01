*Let $T_0$ and $T_1$ be the two tetrahedra of [the complement of the figure-eight knot](#thm:figure-eight-complement), with the face pairings given there. A tetrahedron of the shape $z$ has the parameters $z$, $z' = 1/(1-z)$ and $z'' = 1 - 1/z$ at its three pairs of opposite edges: $z$ at the edges $01$ and $23$, $z'$ at $02$ and $13$, and $z''$ at $03$ and $12$. Classes $[z]$ are taken in the [pre-Bloch group](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class); over a ring it has the same symbols and relations, for elements $z$ such that $z$ and $1 - z$ are units, and with $x - y$ a unit in the five-term relation.*

1. *(over a ring) Let $R$ be a nontrivial commutative ring, and let $z_0, z_1, 1 - z_0, 1 - z_1$ be units of $R$. The equation of the edge $23$ of $T_0$ and the equation of a closed curve around the cusp,*
$$
  z_0\,(z_0'')^2 \cdot z_1'\, z_1^2 = 1, \qquad z_0'' = z_1'',
$$
*hold if and only if $z_0 = z_1 = z$ with $z^2 - z + 1 = 0$. In this case $[z_0] + [z_1] = 2[z]$, and this class is in the Bloch group $\mathcal{B}(R)$.*

2. *(the geometric tetrahedra) Let $\zeta = e^{i\pi/3}$, so $\zeta^2 - \zeta + 1 = 0$. Let two positively oriented ideal tetrahedra tile the quotient of $\mathbb{H}^3$ by a group, with these face pairings. Call this structure complete if the parameters solve the edge equations and every closed curve around the cusp has trivial holonomy. In every complete structure both tetrahedra have the shape $\zeta$, and the sum of their classes is $2[\zeta] \in \mathcal{B}(\mathbb{C})$. The complement of the figure-eight knot is such a manifold.*

3. *(the volume) The Bloch--Wigner function takes $2[\zeta]$ to the volume of the complement, $2D(\zeta) = 2\,\mathrm{Cl}_2(\pi/3)$.*

*Proof.* The idea is that the curve around the cusp compares the two tetrahedra, and the edge then compares two parameters of one tetrahedron.

*Item 1.* The curve cuts off one corner of each tetrahedron, one on its left and one on its right. So its equation says that these two corners have the same parameter, $z_0'' = z_1''$. Since $z = 1/(1 - z'')$, the two shapes are then equal. Call them $z$. Six corners meet at the edge, and with equal shapes their product is $z^3 z' (z'')^2$. The three parameters of a tetrahedron satisfy $z z' z'' = -1$, so $(z z' z'')^2 = 1$ and the product is $z / z'$. It is $1$ exactly when $z = z'$, that is, when $z(1 - z) = 1$, which is $z^2 - z + 1 = 0$. Conversely, for such a root all three parameters are equal to $z$. The second equation is then trivial, and the first reads $z^6 = 1$, which holds because $z^3 = -1$. The sum of the classes is $[z] + [z]$. It is in the Bloch group because $1 - z = z^{-1}$, so $z \wedge (1 - z) = -(z \wedge z) = 0$.

*Item 2.* In a complete structure the product of the parameters around each edge is $1$, and so is the product along every closed curve around the cusp. That these equations hold exactly when the metric is complete is due to Thurston \cite{thurston1978}, Chapter 4. They contain the equations of item 1, so both shapes are the same root of $z^2 - z + 1$. The roots are $e^{\pm i\pi/3}$, and the shape of a tetrahedron in $\mathbb{H}^3$ has a positive imaginary part, so the shape is $\zeta$. The complement of the knot is such a manifold by [the theorem on the two tetrahedra](#thm:figure-eight-complement).

*Item 3.* The images of the two tetrahedra under the group of the manifold tile $\mathbb{H}^3$, so the volume of the quotient is the sum of their volumes. [The volume of an ideal tetrahedron](#thm:ideal-tetrahedron-volume) of the shape $z$ is $D(z)$, and $D$ is additive on classes. $\square$

**Remark (not part of the proved statement).** Item 2 is the geometric reading of $2[\zeta]$, due to Thurston \cite{thurston1978}. A 2--3 move changes the shapes by the five-term pattern \cite{neumann-zagier1985}, so it does not change the class. Hence every triangulation that comes from this one by such moves, with shapes different from $0$, $1$ and $\infty$, has the class $2[\zeta]$ as well.
