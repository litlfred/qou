*Let $R$ be a commutative ring, $k \ge 2$, and take a connected link diagram on the sphere with at least one crossing. Take units $w_{u,c}$, $c = 1, \dots, k$, for the regions $u$, and units for the quanta at the crossings, which are a point of [the diagram with strands of degree $k$](#thm:link-diagram-of-degree-k) at $q = 1$. Suppose that the point is proper:*

1. *at every pass the five tiles are good, so that the shapes and their differences from $1$ are units;*
2. *$w_{u,1}\, w_{u,2} \cdots w_{u,k} = 1$ for every region $u$;*
3. *at each crossing, $w_{t,c} - w_{r,c}$ and $w_{b,c} - w_{r,c}$ are units for all $c$, where $b$, $r$, $t$ are the regions below, on the right and above.*

*If the point solves the equation of every shift that keeps the colours, then there is a matrix $g_u \in \mathrm{SL}_k(R)$ for each region with*
$$
  w_{u,c} \;=\; \frac{\Delta_c(u)}{\Delta_{c-1}(u)} , \qquad c = 1, \dots, k,
$$
*where $\Delta_a(u)$ is the minor of the first $a$ rows and columns of $g_u$. At each crossing there are two transvections $T = 1 + x\,\xi$ and $S = 1 + y\,\eta$ with*
$$
  g_b = g_l\,T , \qquad g_t = g_l\,S , \qquad g_r = g_t\,T \ \text{ at the sign } +1 , \qquad g_r = g_b\,S \ \text{ at the sign } -1 .
$$

So across each strand the matrix changes by the factor $g_{\text{left}}^{-1}\,g_{\text{right}}$ on the right, and the strand that goes over has the same factor before and after the crossing. These are the Wirtinger relations. So the factors are a representation of the link group in $\mathrm{SL}_k(R)$ that sends every meridian to a transvection.

**All solutions.** The theorem is the converse of [the one that starts from a representation](#thm:solutions-from-representations). Every point of that theorem is proper. Lean proves this for points given by units $\Delta_a(u)$ with $\Delta_0 = \Delta_k = 1$. In the other direction the proof shows more than the statement, and this part is not in Lean: the matrices are in general position, and the quanta of the point are those which the first theorem computes from them. So the proper solutions are exactly the solutions of the first theorem. The equations inside a crossing, which appear for $k \ge 3$, bring no solutions of a new kind.

**Why the count.** Lean does not see the sphere. It uses that the diagram is connected and has two more regions than crossings, which is Euler's formula for a connected diagram on the sphere.

**What the conditions mean.** The equations contain only the quotients $w_{u,c}/w_{v,c}$ along the arcs. So condition 2 can be reached by a common change of all regions as soon as $\prod_c w_{u,c}/w_{v,c} = 1$ for every arc. This product does not change along a strand, and it is a condition on the meridian. For $k = 2$ solutions with other values of this product are known. They belong to representations whose meridians have two different eigenvalues \cite{yoon2018-potential}. For $k \ge 3$ we make no statement about them. Condition 3 follows from general position. For $k = 2$ it follows from the first two.

**What was known.** For $k = 2$ over the complex numbers both directions are known: a nondegenerate solution gives a representation in $\mathrm{PSL}_2(\mathbb{C})$, and a representation that lifts to $\mathrm{SL}_2(\mathbb{C})$ and is trivial on no meridian gives a solution \cite{yoon2018-potential}. Cho had proved the second part for boundary-parabolic representations \cite{cho2014-existence}. In both papers the representation is read off the gluing of hyperbolic tetrahedra. We have not found the statement for $k \ge 3$, or for other rings, in the literature.
