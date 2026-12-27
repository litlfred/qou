*Let $I(m,e)$ be the [tetrahedron index](#prop:tetrahedron-index-triality), with $q = t^2$. For $m, e \in \mathbb{Z}$ let*
$$
  J(m,e) = \sum_{a,b \in \mathbb{Z}} (-1)^{b+m}\,t^{-b}\,I(b-m,\,e-a)\,I(b,\,2a-e-b)\,I(b+m,\,-a),
  \qquad N_{m,s} = \sum_{e \in \mathbb{Z}} t^{se} J(m,e) .
$$

*(a) For $|m| \le 2$ and $|s| \le 2$ each power of $t$ receives finitely many non-zero terms in these sums, and $N_{m,s}$ has no term below $t^{-15}$.*

*(b) Expand the following rational functions in powers of $q$:*
$$
\begin{aligned}
  R_{12} &= \frac{2 - 2q - 2q^2 + q^3}{(1-q)^2(1+q)}, &
  L_{31} &= \frac{-1 + q - q^3}{(1-q)^2(1+q)}, \\
  R_{22} &= \frac{-1 + 2q - q^2 + 2q^3 - q^4 + q^5}{(1-q)(1-q^3)}, &
  L_{32} &= \frac{1 - 2q + 2q^2 - q^3 + 3q^4 - q^5}{q\,(1-q)(1-q^3)}, \\
  R_{32} &= \frac{-q^4}{(1-q^2)(1-q^3)}, &
  L_{33} &= \frac{-q}{(1-q^2)(1-q^3)} .
\end{aligned}
$$
*Then the constant terms are*
$$
\begin{aligned}
  [t^0]\bigl(N_{0,0}R_{12} - q^{-1}N_{1,1}R_{22} + q^{-4}N_{2,2}R_{32}\bigr) &= 4, \\
  [t^0]\bigl(L_{31}N_{0,0} - q\,L_{32}N_{-1,1} + q^{4}L_{33}N_{-2,2}\bigr) &= -3 .
\end{aligned}
$$

These are the entries $S^+(0)_{12} = 4$ and $S^+(0)_{31} = -3$ of the [$5_2$ Stokes matrix](#prop:fivetwo-stokes-unimodular).

$J(m,e)$ is the index [@garoufalidis-hodgson-rubinstein-segerman2015] of a triangulation of the $5_2$ complement by three tetrahedra. By [@garoufalidis-gu-marino2023peacock] the Stokes matrix equals the matrix of index series up to explicit factors on the left and on the right. The six functions above are entries, at fugacity $1$, of the two factors that solve the equations of the source. The powers $q^{-1}$, $q^{-4}$, $q$ and $q^{4}$ in (b), and the signs of the middle terms, come from conjugating the index matrix by a diagonal matrix. This normalisation is an input, it is not the one printed in the source, and it is not proved here. It is not proved here that the two combinations in (b) equal $S^+_{12}(q)$ and $S^+_{31}(q)$ beyond the constant term. For the figure-eight knot the corresponding identity for $S^+_{11}$ is [proved to all orders](#prop:figure-eight-index-stokes-entry).
