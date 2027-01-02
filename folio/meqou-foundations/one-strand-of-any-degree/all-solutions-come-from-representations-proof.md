*Proof.* The notation is that of [the first theorem](#thm:solutions-from-representations). For a region let $\Delta_a = w_1 \cdots w_a$, so $\Delta_0 = 1$, and write $l_a$, $b_a$, $r_a$, $t_a$ for these units at the regions of a crossing. At the sign $-1$ count all indices from the other end. Since the quanta only move between the two strands, the products of all states satisfy $l_0 r_0 = b_0 t_0$ and $l_k r_k = b_k t_k$.

**The triangle of a crossing.** Let $\alpha_{ij}$, $\beta_{ij}$, $\nu_{ij}$ be the values of the two strands and of the quanta at the pass $(i,j)$, $0 \le i < j < k$. Define $Y_{ij}$ for $i \le j$ by $Y_{ii} = l_i r_i$ and, with $\alpha_{00} = (t_1/t_0)(r_0/r_1)$ and $\alpha_{ii} = \alpha_{i-1,i}\,\nu_{i-1,i}$ for $i > 0$, by $Y_{i,j+1} = \alpha_{ij}\,Y_{ij}\,r_{j+1}/r_j$. The rules for the charges give $Y_{0j} = b_0 t_j$, $Y_{ik} = b_i t_k$, and
$$
  \beta_{ij} = \frac{r_i\,Y_{i+1,j}}{r_{i+1}\,Y_{ij}} , \qquad \nu_{ij} = \frac{Y_{ij}\,Y_{i+1,j+1}}{Y_{i+1,j}\,Y_{i,j+1}} .
$$
With $W_{ij} = r_{j+1}Y_{ij} - r_jY_{i,j+1}$ and $Z_{ij} = r_{i+1}Y_{ij} - r_iY_{i+1,j}$ put
$$
  L_{ij} = Y_{i+1,j}\,Y_{i,j+1} - Y_{ij}\,Y_{i+1,j+1} \quad (i < j), \qquad L_{jj} = \frac{W_{jj}\,Z_{j,j+1}}{r_j\,r_{j+1}} .
$$
All of these are units, because the tiles are good, with two exceptions: $W_{00}$ and $Z_{k-1,k}$ belong to no tile, and they may be anything. They occur only in $L_{00}$ and $L_{k-1,k-1}$, and these two are in none of the equations below.

**The equations inside a crossing.** For $i < j$ and $j + 1 < k$ there is a shift that changes only the quanta of one crossing: by $1$ at $(i,j)$ and $(i+1,j+1)$ and by $-1$ at $(i,j+1)$ and $(i+1,j)$, where a place with equal indices is left out. The product over the passes telescopes as before, and the equation of this shift is
$$
  L_{ij}\,L_{i+1,j+1} = L_{i+1,j}\,L_{i,j+1} .
$$
So the rows of the triangle $L$ are proportional, and $L_{ij} = U_i\,V_j$ for $i \le j$, for example with $U_i = L_{i,k-1}$ and $V_j = L_{0j}/L_{0,k-1}$. The number $V_0$ occurs only in $L_{00}$ and $U_{k-1}$ only in $L_{k-1,k-1}$, so they are defined by these two values. They need not be units, and all other $U_i$, $V_j$ are.

**Two products.** Put
$$
  \mu_a = b_a \sum_{i < a} \frac{U_i}{b_i b_{i+1}} , \qquad \kappa_a = t_a \sum_{a \le i < k} \frac{V_i}{t_i t_{i+1}} .
$$
Then $Y_{ij} = b_i t_j + \mu_i \kappa_j$ for all $i \le j$. Both sides agree for $i = 0$ and for $j = k$, and the definition of $L_{ij}$ gives $Y_{i+1,j}$ from the three other values, because $Y_{i,j+1}$ is a unit. So the triangle has the form of the first theorem. The units of the four strands at the crossing are then known from the factors of $U$, $V$, $W$ and $Z$, up to one free unit $\tau_a$ for each state $a$: all four may be multiplied by $\tau_a$. At the two ends, where a factor is missing, one uses $b_0\,\Xi_0(t|r) = r_0\,\Xi_0(l|b)$ and $t_k\,\Xi_{k-1}(b|r) = r_k\,\Xi_{k-1}(l|t)$ for the units $\Xi_a$ of the arcs. So the units of the strands are always units. Only the columns may have a coordinate that is not.

**The arcs.** Now take the shifts of the regions. Every change of the region charges with the sum $0$ at each region belongs to a shift. After the sum over the passes of each crossing its equation contains, for each arc, only the quotient $f_a$ of the unit at its beginning and the unit at its end, for the state $a$. The equations say that the product of the $f_a / f_0$ round each region, with signs for the two sides, is $1$. On a sphere such a function on the arcs is a quotient of units at the crossings. Lean proves this from the count of the regions, as in [the theorem on the octahedra](#thm:sphere-condition-from-a-count). So the free units $\tau_a$ can be chosen such that the units at the two ends of each arc agree, up to one factor that does not depend on $a$.

**Matrices at one crossing.** Here the indices are counted in the usual order again, also at the sign $-1$. Let $g_l$ be the diagonal matrix with the minors $l_a$. Let $\xi$ and $\eta$ be the rows with the entries $\Xi_a/l_a$, for the units $\Xi_a$ of the two arcs on the left. The columns $g_l\,x$ and $g_l\,y$ are determined by the steps of $b_a$ and $t_a$. The formulas of elimination in the proof of the first theorem, read backwards, show that $g_l$, $g_l T$, $g_l S$ and $g_r$ have the minors $l_a$, $b_a$, $t_a$, $r_a$, and that the two arcs on the right have the right units too. Here $\mu_0 = 0$ and $\kappa_k = 0$ at the sign $+1$ give $\eta x = \kappa_0$ and the relation $g_r = g_t T$, and at the sign $-1$ one gets $g_r = g_b S$ in the same way.

**Gluing.** Let $H$ be the group of pairs $(n, m)$ of a lower and an upper triangular matrix with ones on the diagonals. It acts by $g \mapsto n\,g\,m^{-1}$, and this changes neither the leading minors nor the units of the arcs. Three facts are needed.

- A matrix whose leading minors are units is carried to the diagonal matrix with the same minors by exactly one element of $H$.
- If $g$ is diagonal, the matrix $g\,(1 + x\,\xi)$ is known from its leading minors and the units of $\xi$, even if these are given only up to a common factor: the minors give the products $x_a \xi_a$.
- If elements of a group on the arcs have product $1$ round each crossing, they are quotients of elements at the regions.

At each crossing let $h_u \in H$ carry the matrix of the region $u$ to the diagonal one. For an arc from $u$ to $v$ the element $h_u h_v^{-1}$ is the same at both ends, by the first two facts. The product of these elements round a crossing is $1$. So there are $z_u \in H$ with $h_u h_v^{-1} = z_u^{-1} z_v$ for every arc. Then $z_u h_u$ is the same for the four regions of a crossing. Let $g_u$ be the diagonal matrix of $u$ moved by $z_u$. At each crossing these four matrices are the local ones moved by one element of $H$. So they have the right minors, and the relations of the crossing hold. $\square$
