*For $N \ge 0$ let*
$$
  \prod_{i=0}^{N-1}(1 - q^i x) = \sum_{n \ge 0} p_{N,n}\,x^n, \qquad
  \prod_{i=0}^{N-1}\frac{1}{1 - q^i x} = \sum_{n \ge 0} h_{N,n}\,x^n, \qquad p_{N,n},\, h_{N,n} \in \mathbb{Z}[[q]].
$$

*(a) $q^N$ divides $p_{N,n} - (-1)^n q^{n(n-1)/2}/(q)_n$ and $h_{N,n} - 1/(q)_n$, for all $n$.*

*(b) For $m, e \in \mathbb{Z}$ let*
$$
  b_N(m,e) = \sum_{n \ge \max(0,-e)} q^{(1-m)n}\, p_{N,n}\, h_{N,n+e}
$$
*be the coefficient of $\zeta^e$ in $\prod_{i<N}(1 - q^{i+1-m}\zeta^{-1}) \cdot \prod_{i<N}(1 - q^i\zeta)^{-1}$. Let $j \in \mathbb{Z}$ and $N > |j| + (2|m| + |j| + 2)(|m| + 1)$. Then the coefficient of $q^j$ in $b_N(m,e)$ equals the coefficient of $q^j$ in $t^{em} I(m,e)$, where $I$ is the [tetrahedron index](#prop:tetrahedron-index-triality).*

With $(x;q)_\infty = \prod_{i \ge 0}(1 - q^i x)$, part (b) says, coefficient by coefficient in $\zeta$ and $q$,
$$
  \sum_{e \in \mathbb{Z}} t^{em}\, I(m,e)\,\zeta^e = \frac{(q^{1-m}\zeta^{-1};q)_\infty}{(\zeta;q)_\infty} .
$$
This is the case of one tetrahedron of the factorisation of an index into two holomorphic blocks, quoted in [@garoufalidis-gu-marino2023peacock]. The parameter $m$ enters only as a shift of the numerator.
