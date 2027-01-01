The idea is that multiplying by $U$ after differentiating does not move a monomial: it sends $U^k$ to $k\,U^k$. So the equation $U f' = m f$ can be read one coefficient at a time. Each monomial that occurs in $f$ then forces $m$ to equal its own exponent, and two different exponents cannot both equal $m$.

**Item 1.** Write $f = \sum_k a_k U^k$. Then $f' = \sum_{k \ge 1} k\, a_k U^{k-1}$ and $U f' = \sum_k k\, a_k U^k$. The coefficient at $U^0$ is $0 = 0 \cdot a_0$.

**Item 2.** Comparing the coefficients of $U^k$ on the two sides of $U f' = m f$ gives $k\, a_k = m\, a_k$, that is $(k - m)\, a_k = 0$. If $a_k \neq 0$ and $R$ has no zero divisors, then $m = k$.

**Item 3.** Let $d = \deg f$. Its leading coefficient $a_d$ is nonzero, so $m = d$ by item 2. If some other coefficient $a_k$, $k \neq d$, were nonzero, item 2 would also give $m = k$, hence $k = d$ in $R$. In characteristic zero the map $\mathbb{N} \to R$ is injective, so $k = d$, a contradiction. So $f = a_d U^d$ and $1 + c = m = d$.

**The free gas.** For $f = z\,U$ we have $U f' = z\,U = 1 \cdot f$, so $m = 1$ and $c = 0$. $\square$
