Let $R$ be a commutative ring and let $U_3(R)$ be the unipotent group of [the theorem on shaped tetrahedra](#meqou-geometry-and-mass:thm:shaped-tetrahedra-qsc-and-nonabelian-stokes), with product $(x, y, w)(x', y', w') = (x + x',\, y + y',\, w + w' + x y')$ and centre $E_{13}(w) = (0, 0, w)$. Choose a direction for each edge. In a triangle or a tetrahedron it runs from the smaller to the larger vertex, and on Bring's map it is the one listed with the map. Let $a$ and $b$ assign an element of $R$ to each edge in this direction, and the opposite element when the edge is run backwards. The edge carries the matrix $(a, b, 0)$ in its direction and the inverse matrix $(-a, -b, ab)$ backwards. The *holonomy* of a path is the product of these matrices along it. Call $a$ *closed* if its sum around every face is zero.

1. **One triangle.** If $a$ and $b$ are closed on the triangle $012$, its holonomy is $E_{13}(a_{01} b_{12})$.
2. **The tetrahedron.** For closed $a$ and $b$, the law of the four faces in that theorem, $f_{012}\,f_{023} = f_{123}^{(0)}\,f_{013}$ with the face $123$ carried to the vertex $0$, reads $E_{13}(a_{01} b_{12})\,E_{13}(a_{02} b_{23}) = E_{13}(a_{12} b_{23})\,E_{13}(a_{01} b_{13})$.
3. **Bring's surface.** Let $a$ and $b$ be closed on the $24$ pentagons of the regular map $\{5, 4\}$ on :refterm[Bring's surface]{#meqou-foundations:brings-surface}. Then the holonomy of each pentagon $f$ is central, $E_{13}(w_f)$, and
   $$
     \sum_{f} w_f = \sum_{j=1}^{4} \Bigl( \oint_{A_j} a \oint_{B_j} b - \oint_{B_j} a \oint_{A_j} b \Bigr),
   $$
   where $A_j, B_j$ are eight closed edge loops at one base point, a pair for each of the four handles, and $\oint$ is the sum along a loop.
