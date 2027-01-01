*For $n \ge 0$ let $E_1^{(n)} = \sum_{s \ge 1} \frac{q^{s(n+1)}}{1 - q^s}$ and $E_2^{(n)} = \sum_{s \ge 1} \frac{s\,q^{s(n+1)}}{1 - q^s}$, and let $E_2 = 1 - 24E_2^{(0)}$. For $m \in \mathbb{Z}$ put $\ell_n(m) = 1 + 2n + m - 3E_1^{(n)}$ and*
$$
  A_{0,n}(m) = 1, \qquad A_{1,n}(m) = \ell_n(m), \qquad A_{2,n}(m) = 6\,\ell_n(m)^2 - 18E_2^{(n)} - E_2 .
$$
*For $k = 0, 1, 2$ and every $m \in \mathbb{Z}$ the sum*
$$
  y_m = \sum_{n \ge 0} \frac{q^{\,n(n+1) + nm}}{(q)_n^3}\,A_{k,n}(m)
$$
*is a Laurent series in $q$ over $\mathbb{Z}$, and for all $m \in \mathbb{Z}$*
$$
  y_m - 3y_{m+1} + (3 - q^{2+m})\,y_{m+2} - y_{m+3} = 0 .
$$

These are the series $H^+_{0,m}$, $H^+_{1,m}$ and $6H^+_{2,m}$ from which, together with three series $H^-_{k,m}$, the [$5_2$ Stokes matrices](#prop:fivetwo-stokes-unimodular) are built. The recursion is the $q$-difference equation of $5_2$ in [@garoufalidis-gu-marino2023peacock]. It holds for negative $m$ too, where the series can start at a negative power of $q$. The factor $6$ in the third series keeps the coefficients in $\mathbb{Z}$.
