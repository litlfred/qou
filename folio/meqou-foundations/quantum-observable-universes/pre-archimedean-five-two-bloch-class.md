*Let $F$ be a nontrivial commutative ring, with $\mathcal{P}(F)$, $\mathcal{B}(F)$ and $\delta[z] = z \wedge (1-z)$ as in the [pre-Archimedean figure-eight class](#prop:pre-archimedean-figure-eight-bloch-class); a symbol $[z]$ is live when $z$ and $1-z$ are units. Let $y \in F$ satisfy $y^3 - 2y^2 + 3y - 1 = 0$, the cubic whose root in the upper half plane is the shape of the three tetrahedra of $S^3 \setminus 5_2$, and put $\varepsilon = y^2 - y + 1$. Then:*

1. *$\varepsilon^3 = y$ and $\varepsilon^2 = 1 - y$. Hence $[y] \in \mathcal{B}(F)$, and $\delta[y] = 0$ already in $\bigwedge^2_{\mathbb{Z}} F^\times$.*
2. *$3[y] = 6[\varepsilon]$ in $\mathcal{P}(F)$, and $3[y] \in \mathcal{B}(F)$.*
3. *Let $z, w \in F$ be shapes ($z$, $1-z$, $w$, $1-w$ units) that satisfy the two gluing rows*

$$
  w\,(1-z)^2\,(1-w) = 1, \qquad (1-z)^2\, w^4 = z^2 .
$$

   *Then $2[z] + 2[w] \in \mathcal{B}(F)$. The shapes $z = -(\varepsilon + \varepsilon^2)$ and $w = \varepsilon$ satisfy both rows, so $2[-(\varepsilon+\varepsilon^2)] + 2[\varepsilon] \in \mathcal{B}(F)$.*

*Proof.* The whole proposition rests on one observation: the shape and its complement are powers of a single unit. Reducing modulo the cubic, $(y^2-y+1)^3 - y$ and $(y^2-y+1)^2 - (1-y)$ are multiples of $y^3 - 2y^2 + 3y - 1$, so $\varepsilon^3 = y$ and $\varepsilon^2 = 1-y$. In particular $\varepsilon^3 + \varepsilon^2 = 1$, so $\varepsilon(\varepsilon + \varepsilon^2) = 1$ and $\varepsilon$ is a unit, and with it $y$ and $1-y$.

For item 1, write the group law of $F^\times$ additively. Then $\delta[y] = \varepsilon^3 \wedge \varepsilon^2 = 6\,(\varepsilon \wedge \varepsilon) = 0$, because the exterior square is alternating. This is the same mechanism as for the figure-eight knot, where $1 - \zeta = \zeta^{-1}$ gives $\delta[\zeta] = -(\zeta \wedge \zeta) = 0$: whenever $z = U^m$ and $1 - z = U^n$ for one unit $U$, $\delta[z] = mn\,(U \wedge U)$ vanishes, with no need to tensor with $\mathbb{Q}$.

For item 2, the same identity at $\varepsilon$ reads $1 - \varepsilon = \varepsilon^5$, so $[\varepsilon] \in \mathcal{B}(F)$ as in item 1. The pair $(x, y') = (\varepsilon, \varepsilon^2)$ is admissible, since $\varepsilon$, $1 - \varepsilon = \varepsilon^5$, $\varepsilon^2$, $1 - \varepsilon^2 = \varepsilon^3$ and $\varepsilon - \varepsilon^2 = \varepsilon^6$ are units. Its five arguments come out as powers of $\varepsilon$: $y'/x = \varepsilon$, $(1-x^{-1})/(1-y'^{-1}) = \varepsilon^3$ and $(1-x)/(1-y') = \varepsilon^5/\varepsilon^3 = \varepsilon^2$. So the five-term relation is $[\varepsilon] - [\varepsilon^2] + [\varepsilon] - [\varepsilon^3] + [\varepsilon^2] = 0$, that is, $[\varepsilon^3] = 2[\varepsilon]$. Since $\varepsilon^3 = y$, this gives $3[y] = 6[\varepsilon]$, and $3[y]$ lies in $\mathcal{B}(F)$ because $[\varepsilon]$ does.

For item 3, write $a, a', b, b'$ for $z, 1-z, w, 1-w$ in $F^\times$, additively. The first row says $b' = -b - 2a'$ and the second says $2a = 2a' + 4b$. Then

$$
  \delta\bigl(2[z] + 2[w]\bigr) = 2\,(a \wedge a') + 2\,(b \wedge b') = 2\,(a \wedge a') - 4\,(b \wedge a') = (2a - 4b) \wedge a' = 2\,(a' \wedge a') = 0 ,
$$

using $b \wedge b = 0$ in the second step and the second row in the fourth. This is the mechanism of Neumann and Zagier, in which the symplectic property of the gluing matrix makes $\delta$ of the shape class vanish; for these two rows it closes with no factor $\det B$ left over. For the last claim, $\varepsilon^3 + \varepsilon^2 = 1$ gives $1 + \varepsilon + \varepsilon^2 = \varepsilon^{-3}$, $1 - \varepsilon = \varepsilon^5$ and $-(\varepsilon + \varepsilon^2) = -\varepsilon^{-1}$, so both rows reduce to $\varepsilon^0 = 1$, and the four elements $z, 1-z, w, 1-w$ are units. $\square$

**Remark (not part of the proved statement).** Every step above is algebraic over $F$; no limit, integral or numerical value enters. The rows in item 3 are the edge equations of an ideal triangulation by four tetrahedra of shapes $\theta, \varepsilon, \varepsilon, \theta$ with $\theta = -(\varepsilon + \varepsilon^2)$, where the second equation $(1-z)\,w^2 = -z$ is squared; here $\theta^3 - \theta + 1 = 0$ and $\varepsilon = \theta^2 - 1$. Let $\Gamma$ be the image of Riley's representation \cite{riley1972} of the $5_2$ knot group. [Four tetrahedra of these shapes and three of shape $y$](#meqou-geometry-and-mass:prop:five-two-four-ideal-tetrahedra) both triangulate $\mathbb{H}^3/\Gamma$. That $\mathbb{H}^3/\Gamma$ is the complement $S^3 \setminus 5_2$ is [proved](#meqou-geometry-and-mass:thm:five-two-complement). The archimedean step comes last and is separate: the Bloch–Wigner regulator $D \colon \mathcal{P}(\mathbb{C}) \to \mathbb{R}$, applied at the root $y$ with positive imaginary part, gives $D(3[y]) = \mathrm{Vol}(5_2)$, and by item 2, $\mathrm{Vol}(5_2) = 6\,D(\varepsilon)$. The two classes $3[y]$ and $2[\theta] + 2[\varepsilon]$ are equal over $\mathbb{C}$ and differ by an element of order $3$ over the trace field ([comparison](#meqou-geometry-and-mass:cor:five-two-triangulation-classes-agree)).
