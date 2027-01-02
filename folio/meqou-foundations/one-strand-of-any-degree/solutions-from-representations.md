*Let $R$ be a commutative ring, $k \ge 2$, and take a closed diagram. Give every region $u$ a matrix $g_u \in \mathrm{SL}_k(R)$, and every arc with $u$ on its left and $v$ on its right a row $\xi$ and a column $x$ such that $g_v = g_u (1 + x\,\xi)$. At a crossing with the regions $b$, $r$, $t$, $l$ let $(x, \xi)$ belong to the arc between $l$ and $b$, and $(y, \eta)$ to the arc between $l$ and $t$. Suppose that*

- *at the sign $+1$ the first strand goes over: $g_r = g_t (1 + x\,\xi)$, the row of the arc between $t$ and $r$ is $\xi$, and that of the arc between $b$ and $r$ is $\eta + (\eta x)\,\xi$;*
- *at the sign $-1$ the second strand goes over: $g_r = g_b (1 + y\,\eta)$, the row of the arc between $b$ and $r$ is $\eta$, and that of the arc between $t$ and $r$ is $\xi + (\xi y)\,\eta$.*

*Each row is asked for up to a unit only. Let $\Delta_a(u)$ be the minor of the first $a$ rows and columns of $g_u$, so $\Delta_0 = \Delta_k = 1$. If the matrices are in general position, as defined below, then the units*
$$
  w_{u,c} \;=\; \frac{\Delta_c(u)}{\Delta_{c-1}(u)}, \qquad c = 1, \dots, k,
$$
*are the charges of a point at $q = 1$ of [the diagram with strands of degree $k$](#thm:link-diagram-of-degree-k), and this point solves the equation of every shift that keeps the colours.*

**Where such matrices come from.** Take a homomorphism $\rho$ from the link group to $\mathrm{SL}_k(R)$ that sends every meridian to a transvection $1 + x\,\xi$ with $\xi x = 0$. Choose two matrices $h$, $h'$ in $\mathrm{SL}_k(R)$ and put $g_u = h\,\rho(\gamma_u)\,h'$, where $\gamma_u$ is the product of the meridians of the arcs on a path from the outer region to $u$, crossed from left to right. Over a field the two conditions are then the relations of the link group. For example, a parabolic representation in $\mathrm{SL}_2$ plus $k - 2$ trivial summands has this form. If $h$ is multiplied on the left by a lower triangular matrix, or $h'$ on the right by an upper triangular one, $w_{u,c}$ changes only by factors that are the same for all regions. Other changes give other values, so there is a family of solutions for each representation that reaches general position. Representations with other meridians, such as the symmetric square of a parabolic one, are not treated.

**General position.** Three kinds of elements have to be units:

- the minors $\Delta_a(u)$;
- for each arc next to a crossing, and $0 \le a < k$, the minor of size $a + 1$ of $g_u$ with its last row replaced by the row of the arc; and for the two arcs on the right of each crossing also the minor of size $a + 1$ of $g_u$ with its last column replaced by $g_u$ times the column of the arc, where $u$ is the region on the left of the arc;
- at each crossing the values $Y_{ij} = \Delta_i(b)\,\Delta_j(t) + \mu_i\,\kappa_j$ with $0 \le i < j \le k$, where $\mu$ and $\kappa$ are the two sequences defined at the start of the proof, and the differences $\Delta_{j+1}(r)\,Y_{ij} - \Delta_j(r)\,Y_{i,j+1}$ with $j < k$ and $\Delta_{i+1}(r)\,Y_{ij} - \Delta_i(r)\,Y_{i+1,j}$. At the sign $-1$ everything is counted from the other end, $a \mapsto k - a$.

We do not show that general position can be reached for a given representation. [For the figure-eight knot and $k = 3$ it can](#prop:figure-eight-in-degree-three).

**What was known.** For $k = 2$ over the complex numbers this is a theorem of Cho: every boundary-parabolic representation in $\mathrm{PSL}_2(\mathbb{C})$ and every diagram, apart from a trivial exception, give a solution, whose region values are the determinants of one fixed vector with the colours of the regions \cite{cho2014-existence}. The colours of regions and arcs come from the quandle of parabolic elements of Inoue and Kabaya \cite{inoue-kabaya2010}. On triangulated manifolds determinants of this kind are the coordinates of boundary-unipotent representations in $\mathrm{SL}(k,\mathbb{C})$, after Fock and Goncharov \cite{garoufalidis-thurston-zickert2011}. We have not found the statement for the crossings of degree $k$ in the literature.
