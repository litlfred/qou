*Let $I(m,e)$ be the [tetrahedron index](#prop:tetrahedron-index-triality) and $F(m,e) = t^{em} I(m,e)$, a Laurent series in $q$. Let $G^0_m, G^1_m$ and $S^+(q)$ be the series and the Stokes matrix of the figure-eight knot, as in [their definition](#prop:figure-eight-stokes-leading).*

*(a) In the sum $\sum_{a,b\in\mathbb{Z}} I(a,b)\,I(b,a)$ each power of $t$ receives finitely many non-zero terms, and*
$$
  \sum_{a,b \in \mathbb{Z}} I(a,b)\,I(b,a) = S^+_{11}(q) = G^0_0(q)\,G^1_0(q) .
$$

*(b) For $i \in \mathbb{Z}$ let $L_i = \sum_{a,b} q^{-ab}\,F(a-i,b)\,F(b,a)$. Then for all $i \in \mathbb{Z}$*
$$
  L_{i+1} + L_{i-1} = (2 - q^i)\,L_i ,
$$
*and $2L_i = G^0_0\,G^1_i + G^1_0\,G^0_i$ for all $i \ge 0$.*

*(c) $S^+_{12} = 2L_0 - L_{-1}$.*

*(d) The coefficient of $q$ in $S^+_{11}$ is $-8$.*

The left side of (a) is the index of the triangulation of the figure-eight complement by two tetrahedra, at flux $0$ and fugacity $1$. That it equals $S^+_{11}$ is stated in [@garoufalidis-gu-marino2023peacock], where it is derived from the block form of the index. The proof here works directly with the sum over the two tetrahedra. By (d) the series $S^+_{11}$ has a negative coefficient, so it is not the graded dimension of a graded vector space.

The statement is about formal series. That $S^+$ is the Stokes matrix of a resummed perturbative series is a conjecture of the source and is not used.
