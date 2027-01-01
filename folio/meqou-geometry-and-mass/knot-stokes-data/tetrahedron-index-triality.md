*Put $q = t^2$ and $(q)_n = \prod_{i=1}^{n}(1 - q^i)$. For $m, e \in \mathbb{Z}$ the tetrahedron index is the formal Laurent series over $\mathbb{Z}$*
$$
  I(m,e) = \sum_{n \ge \max(0,-e)} (-1)^n\, \frac{t^{\,n(n+1) - (2n+e)m}}{(q)_n\,(q)_{n+e}} .
$$

*(a) For all $m, e$,*
$$
  I(m,e) = t^{e}\,I(m+1,e) + t^{-m}\,I(m,e+1), \qquad
  I(m,e) = t^{e}\,I(m-1,e) + t^{-m}\,I(m,e-1) .
$$

*(b) Let $f(m,e)$, for $m, e \in \mathbb{Z}$, be formal series $\sum_{j \in \mathbb{Z}} f_j q^j$ with integer coefficients, not necessarily bounded below, such that for all $m, e$*
$$
  f(m,e) = f(m+1,e) + q^{-m} f(m,e+1), \qquad f(m,e) = q^{e} f(m-1,e) + f(m,e-1).
$$
*If $f(0,0) = f(0,1) = 0$, then $f = 0$.*

*(c) For all $m, e$,*
$$
  I(m,e) = (-t)^{-e}\, I(e, -e-m) .
$$

The recursions in (b) are those of (a) for $F(m,e) = t^{em} I(m,e)$, which is a series in $q$. By (b) a solution is determined by its values at $(0,0)$ and $(0,1)$. The map $(m,e) \mapsto (e,-e-m)$ in (c) has order three. It corresponds to the cyclic relabelling of the three edge parameters of an ideal tetrahedron. The statement is due to Garoufalidis [@garoufalidis2012] and the index to Dimofte, Gaiotto and Gukov [@dimofte-gaiotto-gukov2013].
