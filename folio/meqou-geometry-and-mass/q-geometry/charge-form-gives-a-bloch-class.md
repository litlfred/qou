*A **charge form** consists of finitely many lines $k$ and tiles $a$, an integer charge $\ell_{ak}$ of each tile on each line, an integer multiplicity $s_a$ of each tile, and a symmetric integer form $B_{kj} = B_{jk}$ on the lines. Let $F$ be a nontrivial commutative ring, with $\mathcal P(F)$ and $\mathcal B(F)$ as in [the corollary on the figure-eight complement](#cor:figure-eight-bloch-class). Give each line a unit $u_k \in F^\times$, and each tile the shape*
$$
  z_a = \prod_k u_k^{\ell_{ak}} .
$$
*Suppose that all $1 - z_a$ are units.*

*(a) Let $m$ be an integer such that the $m$-th powers of the two sides of the equations*
$$
  \prod_a\,(1 - z_a)^{s_a\ell_{ak}} = \prod_j u_j^{B_{kj}} \qquad (\text{one for each line } k)
$$
*are equal. Then $m\sum_a s_a[z_a] \in \mathcal B(F)$. In particular, if the equations hold, then $\sum_a s_a[z_a] \in \mathcal B(F)$.*

*(b) For free lines the symmetry is also necessary. Let $\ell_a$ and $q_a$ be vectors in $\mathbb Z^n$, and $s_a$ integers. Then $\sum_a s_a\,\ell_a\wedge q_a = 0$ in $\bigwedge^2\mathbb Z^n$ if and only if the matrix $\sum_a s_a\,\ell_{ak}\,q_{aj}$ is symmetric in $k$ and $j$.*

*(c) The shapes of three knots are cases of (a), each with $m = 1$:*

| Knot | Unit | Tiles and multiplicities | Charges | Form | Class in $\mathcal B(F)$ |
|---|---|---|---|---|---|
| $4_1$ | $\zeta^2 - \zeta + 1 = 0$ | $\zeta$, once | $1$ | $-1$ | $[\zeta]$ |
| $5_2$ | $\varepsilon^3 + \varepsilon^2 = 1$ | $\varepsilon^3$, once | $3$ | $6$ | $[\varepsilon^3]$ |
| $(-2,3,7)$ pretzel | $\varepsilon^3 + \varepsilon^2 = 1$ | $-\varepsilon$, twice; $\varepsilon^2$, once | $(1,1)$; $(0,2)$ | $\begin{pmatrix}0&-4\\-4&2\end{pmatrix}$ | $2[-\varepsilon] + [\varepsilon^2]$ |

*In the last row the two lines carry the units $-1$ and $\varepsilon$.*

With one line for each tile, $\ell_{ak} = \delta_{ak}$ and $s_a = 1$, the equations are Nahm's equations $1 - z_k = \prod_jz_j^{B_{kj}}$ \cite{nahm2007}. Charges are needed when several shapes are built from the same unit, as in the last row of the table. The number $m$ is there for equations that hold only up to a root of unity. If they hold up to sign, then $m = 2$. An example is [the class of the twist knot $K_p$](#prop:bloch-class-of-twist-knots). It has the lines $X$ and $Y$, the tiles $X$, $XY$ and $X/Y$ with the multiplicities $3, -1, -1$, and the form with the diagonal entries $0$ and $-(2p + 1)$ and zeros elsewhere. The equation of the line $Y$ is $(1 - X/Y)/(1 - XY) = -Y^{-(2p+1)}$, so it holds up to sign.

The table gives the class of one shape for $4_1$ and $5_2$. Over $\mathbb C$, take the roots $\zeta$ and $\varepsilon$ with positive imaginary part. [The complement of $4_1$](#cor:figure-eight-bloch-class) consists of two tetrahedra of the shape $\zeta$, so its class is $2[\zeta]$. The complement of $5_2$ [consists of three](#thm:five-two-complement) of the shape $\varepsilon^3$, so its class is $3[\varepsilon^3]$. For the pretzel knot the class is read off the terms of a potential, and it is the definition on the page cited below.

Three earlier calculations are this one: [for $4_1$](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class) and [for $5_2$](#meqou-foundations:prop:pre-archimedean-five-two-bloch-class) from $\delta[z] = 0$, and [for the pretzel knot](#prop:pre-archimedean-pretzel-237-bloch-class), where the sign of $-\varepsilon$ cancels because that tile counts twice. Here the sign is a line like the others. The comparisons between different classes in those results use five-term relations, and they do not follow from the statement above.
