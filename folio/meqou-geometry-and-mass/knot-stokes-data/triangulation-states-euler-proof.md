**Idea.** A factor $1/(q)_n$ counts partitions, and the sign $(-1)^n$ is a parity. So each term of the index is an Euler characteristic. Then only the order of summation is left, and this is a question of lowest degrees.

**Step 1: two rules.** The Euler characteristic of a tensor product is the product of the two series, because degrees add and signs multiply, and in each degree only finitely many pairs of degrees contribute. The Euler characteristic of a direct
sum is the sum of the series, if for every $k$ only finitely many summands have a state of degree at most $k$. Under this condition the degrees of the direct sum are bounded below, and each degree holds finitely many states.

**Step 2: one tetrahedron, $m \le 0$.** The number of partitions of $j$ into parts of size at most $n$ is the coefficient of $q^j$ in $1/(q)_n$. By the first rule, the triples with a fixed $n$ have the Euler characteristic
$$
  (-1)^n\, \frac{t^{\,n(n+1) - (2n+e)m}}{(q)_n\,(q)_{n+e}},
$$
because $2|\lambda| + 2|\mu|$ is a degree in $t$ and $q = t^2$. This is the term $n$ of $I(m,e)$. The lowest degree for a fixed $n$ is $n(n+1) - (2n+e)m$. It grows with $n$, so the second rule applies, and the sum over $n$ is $I(m,e)$. For $m \le 0$ the lowest degree is
smallest at $n = \max(0,-e)$. There it is $-em$ if $e \ge 0$, and $e(e+m) - e$ if $e \le 0$, and both are $d(m,e)$.

**Step 3: one tetrahedron, $m > 0$.** The [threefold symmetry](#prop:tetrahedron-index-triality) gives
$$
  I(m,e) = (-t)^{-e}\, I(e,-e-m) = (-t)^{m}\, I(-e-m,m) .
$$
If $e \le 0$, the first form has the first charge $e \le 0$. If $e > 0$, the second form has the first charge $-e-m < 0$. So Step 2 applies to it, and the factor in front is the change of degree and parity in the definition. The function $d$ satisfies
$d(m,e) = d(e,-e-m) - e$, so the bound on the degrees also carries over. This proves (a).

**Step 4: glued tetrahedra.** By (a) and the first rule, the summand $i$ has no state below the degree $c_i + \sum_j d(m_j,e_j)$, and its Euler characteristic is $\varepsilon_i t^{c_i} \prod_j I(m_j,e_j)$. Condition (F) is what the second rule asks for. This proves (b).

**Step 5: the figure-eight knot.** On each of the three cones on which $d$ is quadratic one checks that
$$
  |a| \le d(a,b) + d(b,a), \qquad |b| \le d(a,b) + d(b,a) .
$$
So if $d(a,b) + d(b,a) \le k$, then $(a,b)$ lies in a square of side $2k$, and (F) holds. By (b) the Euler characteristic is $\sum_{a,b} I(a,b) I(b,a)$, which is [the series $S^+_{11}$](#prop:figure-eight-index-stokes-entry). $\blacksquare$

**Where the change of charges is used.** If the formula for $m \le 0$ were also used for $m > 0$, the charges $(a,0)$ with $a > 1$ would have states of negative degree. Also, for every $a > 0$ the pair $(a,0)$, $(0,a)$ would have a state of degree $0$, so there would be infinitely many states of degree $0$. The Euler characteristic of
that sum is not defined.
