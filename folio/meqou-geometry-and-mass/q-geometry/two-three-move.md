*Let $P_0, \dots, P_4$ be five points of the projective line over a nontrivial commutative ring $R$, given by pairs $P_i = (a_i, b_i)$. Write $[ij] = a_i b_j - a_j b_i$. The points are in general position when all $[ij]$ with $i \neq j$ are units. They span a bipyramid with the axis $\{0,3\}$ and the equator $\{1,2,4\}$. It can be cut into the two tetrahedra $0124$ and $1243$ with the common face $124$, or into the three tetrahedra $0123$, $0134$ and $0243$ around the axis. A **2--3 move** replaces one cut by the other.*

*The parameter of the edge $ij$ in the tetrahedron $ijkl$ is the cross-ratio*
$$
  z_{ij|kl} = \frac{[ik]\,[jl]}{[il]\,[jk]} ,
$$
*the coordinate of $P_l$ when $P_i, P_j, P_k$ are put at $\infty, 0, 1$. The shape of a tetrahedron $ijkl$, with the vertices in this order, is $z_{ij|kl}$. Exchanging $k$ and $l$ inverts the parameter. So at the other edges the vertices are taken in an order that is an even permutation of the order in which the tetrahedron is listed above. A pair $(x, y)$ is admissible when $x$, $y$, $1-x$, $1-y$ and $x-y$ are units. Classes $[z]$ are taken in the [pre-Bloch group](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class); over a ring it has the same symbols and relations, for elements $z$ such that $z$ and $1-z$ are units, with one five-term relation for each admissible pair, and $[z] = 0$ for all other $z$.*

1. *(the five shapes) Let the points be in general position, and let $x$ and $y$ be the shapes of $0123$ and $0124$. Then $(x, y)$ is admissible, and the shapes of $0134$, $0243$ and $1243$ are*
$$
  \frac{y}{x}, \qquad \frac{1-x}{1-y}, \qquad \frac{1-x^{-1}}{1-y^{-1}} .
$$
*Every admissible pair comes from five points in this way.*

2. *(the gluing equations) The product of the three parameters at the axis is $1$. At each of the nine other edges of the bipyramid, the product of the parameters is the same for both cuts.*

3. *(the class) In a triangulation in which the other tetrahedra have any shapes, the sum of the classes of all shapes is the same before and after the move.*

4. *(the space) Let two gluings of tetrahedra along their faces differ by a 2--3 move: three different tetrahedra around an edge are replaced by two with a common face, and all outer faces stay glued in the same way. Then the glued spaces, without the vertices, are homeomorphic.*

*Proof.* The idea is that a cross-ratio is a quotient of brackets, and brackets that two neighbouring tetrahedra share cancel.

*Items 1 and 2.* Let two tetrahedra $ijkl$ and $ijlm$ lie side by side at the edge $ij$. In the product of their parameters the brackets with $P_l$ cancel, so
$$
  z_{ij|kl}\; z_{ij|lm} = z_{ij|km} .
$$
This is the whole of item 2. At an edge of the boundary, one cut has one tetrahedron and the other cut has two that lie side by side, and the rule says that their products agree. At the axis the three tetrahedra go once around, and the rule gives $z_{ij|kl}\, z_{ij|lk} = 1$. The same rule gives the shape of $0134$: the tetrahedra $0123$ and $0134$ lie side by side at the edge $01$, and together they have the parameter $y$. So the shape of $0134$ is $y/x$. For the next two shapes one needs the parameters at other edges. The identity $[ij][kl] - [ik][jl] + [il][jk] = 0$ says that $z_{ij|kl} + z_{ik|jl} = 1$, and exchanging $i$ and $j$ inverts the parameter. So $z_{02|13} = 1-x$ and $z_{02|14} = 1-y$, and the rule at the edge $02$ gives $z_{02|43} = (1-x)/(1-y)$, the shape of $0243$. In the same way $z_{12|03} = 1-x^{-1}$ and $z_{12|04} = 1-y^{-1}$, and the rule at the edge $12$ gives $z_{12|43}$, the shape of $1243$. All brackets are units, so $x$, $y$, $1-x$ and $1-y$ are units. Also $x - y = x\,(1 - y/x)$, and $1 - y/x = z_{03|14}$ is a unit, so $x - y$ is a unit. Conversely, for an admissible pair take the points $\infty, 0, 1, x, y$. Their brackets are, up to sign, $1$, $x$, $y$, $1-x$, $1-y$ and $x-y$.

*Item 3.* The three shapes around the axis are $x$, $y/x$, $(1-x)/(1-y)$, and the two others are $y$ and $(1-x^{-1})/(1-y^{-1})$. The five-term relation for $(x, y)$ is
$$
  [x] - [y] + \Big[\frac{y}{x}\Big] - \Big[\frac{1-x^{-1}}{1-y^{-1}}\Big] + \Big[\frac{1-x}{1-y}\Big] = 0 ,
$$
which says that the two sums are equal. The other tetrahedra do not change.

*Item 4.* Both cuts are cuts of one solid bipyramid. Let the axis meet the common face in its centre. Then a point of the bipyramid has coordinates in a tetrahedron of the first cut and in a tetrahedron of the second, and one is a piecewise linear function of the other. On a face between two tetrahedra of a cut, the two descriptions agree. On the boundary of the bipyramid, the change of coordinates respects the gluing, because the move does not change how the outer faces are glued. So the two changes of coordinates define maps between the glued spaces. They are continuous, and each is the inverse of the other. $\square$

**Remark (not part of the proved statement).** For ideal tetrahedra in $\mathbb{H}^3$ the five points lie on the boundary $\mathbb{P}^1(\mathbb{C})$. The products in item 2 are then the factors that the bipyramid contributes to the gluing equations of \cite{neumann-zagier1985}. At the axis this is the whole equation. The five-term relation is used in the form of Suslin \cite{suslin1991}.
