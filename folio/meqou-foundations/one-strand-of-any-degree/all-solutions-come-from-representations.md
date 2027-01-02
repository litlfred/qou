*Let $R$ be a commutative ring, $k \ge 2$, and take a connected link diagram on the sphere with at least one crossing. Take units $w_{u,c}$, $c = 1, \dots, k$, for the regions $u$, and units for the quanta at the crossings, which are a point of [the diagram with strands of degree $k$](#thm:link-diagram-of-degree-k) at $q = 1$. Suppose that at every pass the five tiles are good, so that the shapes and their differences from $1$ are units.*

*If the point solves the equation of every shift that keeps the colours, then there is a matrix $g_u \in \mathrm{GL}_k(R)$ for each region with*
$$
  w_{u,c} \;=\; \frac{\Delta_c(u)}{\Delta_{c-1}(u)} , \qquad c = 1, \dots, k, \qquad \det g_u = w_{u,1}\,w_{u,2} \cdots w_{u,k} ,
$$
*where $\Delta_a(u)$ is the minor of the first $a$ rows and columns of $g_u$. At each crossing there are rows $\xi$, $\eta$ and columns $x$, $y$ such that $T = 1 + x\,\xi$ and $S = 1 + y\,\eta$ satisfy*
$$
  g_b = g_l\,T , \qquad g_t = g_l\,S , \qquad g_r = g_t\,T \ \text{ at the sign } +1 , \qquad g_r = g_b\,S \ \text{ at the sign } -1 .
$$
*Here $b$, $r$, $t$, $l$ are the regions below, on the right, above and on the left.*

So across each strand the matrix changes by the factor $g_{\text{left}}^{-1}\,g_{\text{right}}$ on the right, and the strand that goes over has the same factor before and after the crossing. These are the Wirtinger relations. So the factors are a representation of the link group in $\mathrm{GL}_k(R)$ that sends every meridian to an invertible matrix of the form $1 + x\,\xi$. We call such a matrix a *pseudo-reflection*. Its determinant $\delta = 1 + \xi x$ is one number for each component of the link. If $\delta = 1$ it is a transvection.

**All solutions.** The theorem is the converse of [the one that starts from a representation](#thm:solutions-from-representations), and the only condition on the point is the one without which the equations have no meaning. The proof shows more than the statement, and this part is not in Lean: the matrices are in general position, and the quanta of the point are those which the first theorem computes from them. So the solutions with good tiles are exactly the solutions of the first theorem. The equations inside a crossing, which appear for $k \ge 3$, bring no solutions of a new kind.

**The determinant of a strand.** The product of the $k$ states of a strand is $\delta^{-1}$ or $\delta$, for the two sides from which it is read. The equations inside a crossing put no condition on $\delta$. A representation $\rho$ in $\mathrm{SL}_2$ whose meridians have the eigenvalues $m$ and $1/m$, and are not scalar, gives meridians of this kind: take $m\,\rho$ and add $k - 2$ trivial summands. Then $\delta = m^2$. Permutations give $\delta = -1$, since a transposition is a reflection: [the trefoil has such a solution in degree three](#prop:trefoil-in-degree-three). The group of the trefoil is the braid group on three strands, with $\sigma_1$ and $\sigma_2$ as meridians, and the Burau representation sends them to pseudo-reflections with $\delta = -t$.

**Why the count.** Lean does not see the sphere. It uses that the diagram is connected and has two more regions than crossings, which is Euler's formula for a connected diagram on the sphere.

**What was known.** For $k = 2$ over the complex numbers both directions are known: a nondegenerate solution gives a representation in $\mathrm{PSL}_2(\mathbb{C})$, and a representation that lifts to $\mathrm{SL}_2(\mathbb{C})$ and is trivial on no meridian gives a solution \cite{yoon2018-potential}. The meridians may have two different eigenvalues there. Cho had proved the second part for boundary-parabolic representations \cite{cho2014-existence}. In both papers the representation is read off the gluing of hyperbolic tetrahedra. We have not found the statement for $k \ge 3$, or for other rings, in the literature.
