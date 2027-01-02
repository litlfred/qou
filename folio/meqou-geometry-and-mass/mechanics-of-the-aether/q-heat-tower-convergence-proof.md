There are many partitions and the coefficients may be large, but the rates are exponentially larger. The right way to sort the partitions is by their longest side, not by their size.

**A long side forces a large rate.** Let $m \ge 3$ be the larger of the first row and the first column of $\lambda$. The last cell of that row or column has the content $m - 1$ or $1 - m$, and contributes $[m-1]_q[m]_q$ or $[m-1]_q[m-2]_q$ to $\mu_\lambda(q)$. No cell contributes a negative number, so $\mu_\lambda(q) \ge [m-1]_q[m-2]_q \ge q^{m-3}$.

**There are few partitions with that side.** They fit in an $m \times m$ square. So there are at most $2^{m^2}$ of them, each has at most $m^2$ cells, and $\lVert v_\lambda \rVert \le D^{m^4}$.

**The sum.** The partitions with the longest side $m$ contribute at most $2^{m^2} D^{m^4} e^{-t q^{m-3}}$ in total. The logarithm of the first two factors is a polynomial in $m$, and $t\,q^{m-3}$ grows exponentially because $q > 1$ and $t > 0$. So the bounds have a finite sum over $m$, and the series converges absolutely in the Banach space $E$.

**The hook dimensions.** Every factor of $[n]_q!$ is at most $(2q)^n$, and the product of the hook numbers is at least $1$. $\square$
