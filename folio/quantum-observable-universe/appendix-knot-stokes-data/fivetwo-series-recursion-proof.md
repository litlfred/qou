The exponent $e_m(n) = n(n+1) + nm$ is quadratic in $n$ with positive leading coefficient. So each power of $q$ receives finitely many terms and the sum is a Laurent series.

Let $\theta_m(n)$ be the $n$-th term of $y_m$. One shows, for all $n \ge 0$,
$$
  \theta_m(n+1) - 3\theta_{m+1}(n+1) + 3\theta_{m+2}(n+1) - \theta_{m+3}(n+1) = q^{2+m}\,\theta_{m+2}(n), \tag{1}
$$
$$
  \theta_m(0) - 3\theta_{m+1}(0) + 3\theta_{m+2}(0) - \theta_{m+3}(0) = 0 . \tag{2}
$$
Summing (1) over $n$ and adding (2) gives the recursion.

*(2)* For $n = 0$ the term is $A_{k,0}(m)$, a polynomial in $m$ of degree at most $2$. Its third difference is zero.

*(1)* Put $Q = q^{n+1}$ and $\lambda = Q/(1-Q)$. One has $e_{m+i}(n+1) = e_m(n+1) + i(n+1)$ and $e_m(n+1) = e_{m+2}(n) + 2 + m$. Also $(q)_{n+1} = (q)_n(1 - Q)$. So (1) is equivalent to
$$
  \sum_{i=0}^{3}(-1)^i\binom{3}{i}Q^i\,A_{k,n+1}(m+i) = (1-Q)^3\,A_{k,n}(m+2) . \tag{3}
$$
Write $\ell = \ell_{n+1}(m)$. Then $\ell_{n+1}(m+i) = \ell + i$. From
$$
  E_1^{(n)} = E_1^{(n+1)} + \lambda, \qquad E_2^{(n)} = E_2^{(n+1)} + \frac{Q}{(1-Q)^2}
$$
one gets $\ell_n(m+2) = \ell - 3\lambda$. One uses the sums
$$
\begin{aligned}
  \sum_i (-1)^i\tbinom3i Q^i &= (1-Q)^3, \\
  \sum_i (-1)^i\tbinom3i\, i\,Q^i &= -3Q(1-Q)^2, \\
  \sum_i (-1)^i\tbinom3i\, i^2 Q^i &= -3Q(1-Q)(1-3Q) .
\end{aligned}
$$

For $k = 0$ equation (3) is the first sum. For $k = 1$ the left side is $(1-Q)^3\ell - 3Q(1-Q)^2 = (1-Q)^3(\ell - 3\lambda)$.

For $k = 2$ let $c = 18E_2^{(n+1)} + E_2$. The left side divided by $(1-Q)^3$ is
$$
  6\ell^2 - c - 36\,\ell\lambda - \frac{18\,Q(1-3Q)}{(1-Q)^2} .
$$
The right side divided by $(1-Q)^3$ is
$$
  6(\ell - 3\lambda)^2 - c - \frac{18\,Q}{(1-Q)^2} = 6\ell^2 - 36\,\ell\lambda - c + \frac{54Q^2 - 18Q}{(1-Q)^2} .
$$
The two are equal. $\square$
