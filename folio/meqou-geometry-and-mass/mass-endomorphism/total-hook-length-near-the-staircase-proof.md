**The sum over the rows.** The total hook length is the sum of $i + j - 1$ over the cells $(i, j)$, as on [the page of the minimum](#prop:binding-period-involution-statistic-hook-minimum). In row $i$ the sum of $j$ is $\lambda_i (\lambda_i + 1)/2$. So
$$
  2 H(\lambda) = \sum_{i} \lambda_i\, (\lambda_i + 2i - 1) .
$$

**Item 1.** We subtract $(2k + 1)\, n = (2k+1) \sum_i \lambda_i$. With $d_i = k + 1 - i$,
$$
  2 H(\lambda) - (2k + 1)\, n = \sum_{i=1}^{\ell} \bigl( (\lambda_i - d_i)^2 - d_i^2 \bigr) , \qquad \ell = \ell(\lambda) .
$$
Let $S = \sum_{j=1}^{k} j^2$.

*Let $\ell \ge k$.* The terms with $i \le k$ are at least $-d_i^2$, and their sum is at least $-S$. For $k < i \le \ell$ we have $d_i \le 0$ and $\lambda_i \ge 1$, so the term $\lambda_i^2 - 2 d_i \lambda_i$ is at least $1 - 2 d_i = 2(i - k) - 1$. These numbers are $1, 3, 5, \dots$, and their sum is $(\ell - k)^2$.

*Let $\ell < k$.* The sum is at least $-\sum_{i \le \ell} d_i^2 = -S + \sum_{j=1}^{k - \ell} j^2 \ge -S + (k - \ell)^2$.

In both cases $2 H(\lambda) \ge (2k + 1)\, n - S + (\ell - k)^2$. Now $(2k + 1)\, T_k = 3 S$, so $(2k+1)\, n = 3S + (2k + 1) r$. By the page of the minimum, $H_{\min}(n) = S + r (k + 1)$, since there are $r$ cells of level $k + 1$. Hence
$$
  2 H(\lambda) - 2 H_{\min}(n) \ge (2k + 1) r - 2 r (k + 1) + (\ell - k)^2 = (\ell - k)^2 - r .
$$
The conjugate partition has the same total hook length, and its number of rows is $\lambda_1$. This gives the statement on columns.

**Item 2.** Let $\delta = \delta_k$. Then
$$
  \lambda_i (\lambda_i + 2i - 1) - \delta_i (\delta_i + 2i - 1) = u_i\, (u_i + 2 \delta_i + 2i - 1) .
$$
For $i \le k + 1$ we have $\delta_i = k + 1 - i$, and the number $2 \delta_i + 2i - 1$ is $2k + 1$. For $i \ge k + 2$ we have $\delta_i = 0$ and $u_i = \lambda_i$, and it is $2i - 1 = (2k + 1) + 2(i - k - 1)$. As $\lambda$ and $\delta$ have the same size, $\sum_i u_i = 0$, and the part with $2k + 1$ drops out. We divide by $2$ and get the formula. Both sums on the right are at least $0$. If $H(\lambda) = H(\delta)$, then all $u_i$ are $0$. $\square$
