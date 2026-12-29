One says here that a function $f(M, n)$ is eventually small if it satisfies the condition of the statement: for every $\varepsilon > 0$ there is $M_0$ such that for every $M \ge M_0$ there is $n_0$ with $|f(M,n)| \le \varepsilon$ for all $n \ge n_0$. A sum of two eventually small functions is eventually small: use $\varepsilon/2$ for each, and the larger $M_0$ and $n_0$. A constant times an eventually small function is eventually small. So a finite linear combination of eventually small functions, with coefficients that do not depend on $M$ and $n$, is eventually small.

By [the previous proposition](#prop:q-hankel-kernel-orthogonality), for all $r, s \in \mathbb{Z}$ the function
$$
  f_{rs}(M, n) = \sum_{k=-M}^{M-1} H_n(r, k)\,H_n(k, s) - \delta_{rs}\,E_n^2
$$
is eventually small. Exchange the finite sums:
$$
  \sum_{k=-M}^{M-1} H_n(m, k)\,\hat c_n(k) - E_n^2\,c(m) = \sum_s c(s)\,f_{ms}(M, n) .
$$
Since $H_n(k, r) = H_n(r, k)$, also
$$
  \sum_{k=-M}^{M-1} \hat c_n(k)^2 - E_n^2\sum_s c(s)^2 = \sum_{r, s} c(r)\,c(s)\,f_{rs}(M, n) .
$$
Both right sides are finite linear combinations with fixed coefficients. $\square$
