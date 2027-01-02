On the page about [the $1$-loop invariant of a $2$-bridge knot](#prop:two-bridge-one-loop-torsion) two things are made from the same numbers $x_1, x_2, \dots$: the shapes of ideal tetrahedra, and matrices that represent the knot group. Here we show that they fit together. The tetrahedra can be placed in the projective line, one after the other, with these shapes, and the matrices are what we need to go from one place to the next. So the representation is the holonomy of the glued tetrahedra. This holds over every commutative ring, where no hyperbolic space is at hand.

*Setting.* We keep the notation of that page. $D$ is the diagram with the crossings $0, 1, \dots, n$, and $\mathcal{T}_D$ is its collapsed triangulation. The crossing $i$ is on the left or on the right. We call this side $\ell_i$, and we suppose that $\ell_1, \dots, \ell_{n-1}$ are not all equal. $R$ is a commutative ring, and the shapes solve the gluing equations and the meridian equation, with $z$ and $1-z$ units. This gives units $x_1, \dots, x_{n-2}$, and we put $x_{n-1} = 0$. We write $i^*$ for the side opposite to $\ell_i$.

*The matrices.* Put $b_L = 1$ and $b_R = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$. These belong to the two outer regions of $D$. Between the crossings there are two inner regions beside each other, left and right. Below the crossing $i$ they have the matrices $g_i^L, g_i^R \in \mathrm{SL}_2(R)$. They begin with
$$
  g_0^L = \begin{pmatrix} 1 & 0 \\ \pm (x_1 - 1) & 1 \end{pmatrix} , \qquad g_0^R = g_0^L\, b_R ,
$$
with the sign $+$ if $\ell_1 = L$ and $-$ if $\ell_1 = R$. A crossing changes only the region on its side $c = \ell_i$, by $g_i^{c} = g_{i-1}^{i^*} (g_{i-1}^{c})^{-1} b_{c}$. If a path goes down through one region and up through another one, its class in the knot group has a quotient of two such matrices.

*The points.* A point of the projective line over $R$ is a vector $(a, b)$ up to a unit. We write $m$ for $(m, 1)$ and $\infty$ for $(1, 0)$, and $[u, v] = u_1 v_2 - u_2 v_1$. Three strands matter below the crossing $i$, for $0 \le i \le n - 1$:

- There is an outer strand on each side $c \in \{L, R\}$. It has the matrix $b_c^{-1} g_i^c$, and there is exactly one $\sigma_i^c \in R$ such that this matrix fixes the vector $(\sigma_i^c, 1)$.
- The middle strand has the matrix $(g_i^L)^{-1} g_i^R$. For $i \ge 1$ there is exactly one $\mu_i \in R$ such that it fixes the vector $(\mu_i, 1)$.

Here the vector itself is fixed, not only the point; if $R$ has nilpotent elements, a matrix can fix more points. Each matrix $g$ also gives the point $P(g) = g^{-1} \infty$.

*Then:*

1. *Let $(\gamma, \delta)$ be the lower row of $g_i^L$ or of $g_i^R$. Then $\mu_i\, \gamma + \delta = x_i$ for $1 \le i \le n - 1$. If $\sigma$ is the fixed point of the outer strand beside this region, then $\sigma \gamma + \delta = 1$.*

2. *The triangulation $\mathcal{T}_D$ has up to three tetrahedra at a crossing: $N_i$ for $2 \le i \le n-1$, $S_i$ for $1 \le i \le n-2$, and $I_i$ for $2 \le i \le n-2$. We give their vertices the points*

   | tetrahedron | points | parameter |
   | --- | --- | --- |
   | $N_i$ | $\mu_{i-1},\; \mu_i,\; P(g_{i-1}^{\ell_i}),\; \infty$ | $x_{i-1}$ |
   | $S_i$ | $\sigma_i^{\ell_i},\; \mu_i,\; P(g_i^{\ell_i}),\; \infty$ | $x_i^{-1}$ |
   | $I_i$ | $\mu_{i-1},\; \mu_i,\; \infty,\; P(g_i^{i^*})$ | $x_i / x_{i-1}$ |

   *Then $[u, v]$ is a unit for any two of the four points of a tetrahedron. The parameter in the table is the cross-ratio $[u_1, u_3] [u_2, u_4] / ([u_1, u_4] [u_2, u_3])$ of the four points in the given order. It is the shape of the tetrahedron, or its inverse if the crossing is on the left.*

3. *There are elements $\theta(F) \in \mathrm{SL}_2(R)$, one for each face $F$ of a tetrahedron, seen from this tetrahedron, such that*

   *(a) the two sides of a glued face have inverse elements, and the product of the elements around each edge of $\mathcal{T}_D$, in the order in which the faces are crossed, is $1$;*

   *(b) $\theta(F)$ is $1$, or a quotient $g^{-1} g'$ of the matrices of two regions, where the way through the face goes down through the first region and up through the second one, under the strand between them (at one face of $S_1$, under two strands), or the inverse of such a quotient;*

   *(c) if the face $F$ is glued to a face of a second tetrahedron, then $\theta(F)^{-1}$ carries the points at the three vertices of $F$ to the points at the three vertices of the second tetrahedron to which they are glued.*

By (a) the elements $\theta(F)$ give a matrix for every closed path that runs through the tetrahedra, and homotopic paths have the same matrix. By (b) it is the matrix of the path under the representation of the knot group. By (c) this matrix is the one that we find when we place the tetrahedra along the path, which is the holonomy of the shapes.

*The meaning of $x_i$.* By item 1, the number $x_i$ measures the fixed point of the middle strand against the point $P(g)$ of a region beside it, in a scale in which the outer strand has the value $1$: in brackets, $x_i = [\mu_i, P(g)] / [\sigma, P(g)]$. The last equation $x_{n-1} = 0$ says that $\mu_{n-1}$ and $P(g)$ are the same point. So in $S_{n-1}$ and $I_{n-1}$ two vertices would have the same point, and in $\mathcal{T}_D$ these tetrahedra are missing. In the same way $N_1$ and $I_1$ are missing: the middle strand below the crossing $0$ fixes $\infty$, so $\infty$ would appear twice.

*The figure-eight knot.* Here $n = 3$, and we take $\ell_1 = L$ and $\ell_2 = R$. Let $x_1 = \omega$. The last equation is $\omega^2 - \omega + 1 = 0$. The two tetrahedra have the points
$$
  S_1 : \; -\omega,\; 0,\; -1,\; \infty , \qquad N_2 : \; 0,\; -1,\; \omega^2,\; \infty .
$$
Over the complex numbers, with $\omega = e^{\pi i / 3}$, these are two regular ideal tetrahedra.

*The complex numbers.* Let $R = \mathbb{C}$. If all shapes have positive imaginary part, then the glued tetrahedra form a hyperbolic manifold \cite{thurston1978}, which is complete because the meridian equation holds. Its holonomy is the representation above, up to the sign of the matrices. All imaginary parts can be positive only if the sides $\ell_1, \dots, \ell_{n-1}$ alternate: if $\ell_i = \ell_{i+1}$, then the shapes of $S_i$ and $N_{i+1}$ are inverse to each other. For every hyperbolic $2$-bridge knot there is still a solution whose holonomy is that of the complete hyperbolic structure, where some tetrahedra may be turned over or flat \cite{garoufalidis-yoon-2024}. For this solution the torsion on [the page about the $1$-loop invariant](#prop:two-bridge-one-loop-torsion) is the torsion of the hyperbolic structure.

**Earlier work.** Riley found the representations of $2$-bridge knot groups that send meridians to parabolic matrices \cite{riley1972}. That shapes which solve the gluing equations give a developing map and its holonomy is due to Thurston \cite{thurston1978}. For the octahedral decomposition of any knot diagram over the complex numbers, Kim, Kim and Yoon write the developing map and the matrices of the meridians in terms of the segment variables \cite{kim-kim-yoon2018}. Their formulas are for the decomposition before the collapse. The collapse goes back to Thurston, Weeks and Yokota; we use it in the form that Garoufalidis and Yoon describe \cite{garoufalidis-yoon-2024}. What we add is the explicit table for this triangulation and a proof over every commutative ring, checked by computer.
