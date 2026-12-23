Both sides are sums of the same double series, taken in the two possible orders. For $n \ge 1$ and $m \ge 0$ put
$$
  a_{n,m} = \frac{(-1)^{n+1}}{n}\bigl(x\,q^{-(2m+1)}\bigr)^n .
$$

*Absolute convergence.* Put $r = |x|/|q| < 1$ and $s = |q|^{-2} < 1$. Then $|x\,q^{-(2m+1)}| = r s^m$, so $|a_{n,m}| \le r^n s^{mn} \le r^n s^m$, because $n \ge 1$. The product of the two geometric series $\sum r^n$ and $\sum s^m$ converges, so the double series converges absolutely, and the two orders of summation give the same value.

*Sum over $m$.* For fixed $n$ the terms form a geometric series with ratio $q^{-2n}$, and
$$
  \sum_{m \ge 0} q^{-(2m+1)n} = \frac{q^{-n}}{1 - q^{-2n}} = \frac{1}{q^n - q^{-n}} = \frac{1}{h\,[n]_q}.
$$
Here $q^n \neq q^{-n}$, since the absolute values differ. So $\sum_m a_{n,m} = h^{-1}(-1)^{n+1}x^n/(n\,[n]_q)$.

*Sum over $n$.* For fixed $m$ the number $u = x\,q^{-(2m+1)}$ has $|u| \le r < 1$, and $\sum_n a_{n,m}$ is the Taylor series of $\ln(1 + u)$.

Equating the two iterated sums and multiplying by $h$ gives the formula. The rows and the columns of an absolutely convergent double series have absolutely convergent sums, so both series in the statement converge absolutely. $\square$
