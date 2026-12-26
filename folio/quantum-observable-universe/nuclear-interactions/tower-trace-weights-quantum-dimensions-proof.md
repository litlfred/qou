*(a)* Take $n = 0$. The equations say $w_0 = s\,w_1$ and $w_{m+1} = s\,(w_{m+2} + w_m)$. Multiply by $[2]_q$ and use $s\,[2]_q = 1$:
$$
  w_1 = [2]_q\,w_0, \qquad w_{m+2} = [2]_q\,w_{m+1} - w_m .
$$
So all $w_m$ are determined by $w_0$. The quantum integers satisfy $[2]_q\,[m+2]_q = [m+3]_q + [m+1]_q$: multiply $[m+2]_q = q^{m+1} + q^{m-1} + \dots + q^{-m-1}$ by $q$ and by $q^{-1}$, and collect the terms. With $[1]_q = 1$, the numbers $w_0\,[m+1]_q$ satisfy the same recursion with the same start. Hence $w_m = w_0\,[m+1]_q$ by induction. Conversely, for $w_m = [m+1]_q$ the two relations hold, and multiplying them by $s^{n+1}$ gives the equations for every $n$.

*(b)* Put $f_{n,k} = \binom{n}{k} - \binom{n}{k-1}$, with $f_{n,0} = 1$, and $y(n, m) = [m+1]_q / [2]_q^{\,n}$. Put $y(n,-1) = 0$, which agrees with $[0]_q = 0$. By (a) and its converse,
$$
  y(n, m) = y(n+1, m+1) + y(n+1, m-1) \qquad (m \ge 0).
$$
By Pascal's rule, $f_{n+1,k} = f_{n,k} + f_{n,k-1}$ for $k \ge 1$. Let $\Sigma_n$ be the sum in (b), $\Sigma_n = \sum_{k \le n/2} f_{n,k}\,y(n, n-2k)$. Then
$$
  \Sigma_n = \sum_{k \le n/2} f_{n,k}\,y(n+1, n+1-2k) + \sum_{k \le n/2} f_{n,k}\,y(n+1, n+1-2(k+1)) .
$$
In the second sum write $k$ for $k + 1$. The coefficient of $y(n+1, n+1-2k)$ is then $f_{n,k} + f_{n,k-1} = f_{n+1,k}$. It remains to compare the ranges of $k$. If $n$ is even, the second sum contains the additional index $k = n/2 + 1$, whose term is $y(n+1,-1) = 0$. If $n$ is odd, the index $k = (n+1)/2$ occurs in $\Sigma_{n+1}$ and only in the second sum. This is correct, because $f_{n,(n+1)/2} = 0$ by the symmetry of the binomial coefficients. So $\Sigma_n = \Sigma_{n+1}$. Since $\Sigma_0 = [1]_q = 1$, all $\Sigma_n$ are $1$. $\square$
