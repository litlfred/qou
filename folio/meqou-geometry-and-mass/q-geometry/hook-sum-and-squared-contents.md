For a partition $\lambda$ of $n$ let $f^\lambda$ be the number of standard tableaux, $H(\lambda)$ the sum of its hook lengths, and $p_2(\lambda) = \sum_\square c(\square)^2$ the [sum of its squared contents](#prop:content-sums-over-partitions). Let $c_k = \binom{2k}{k}$. For $m \ge 0$ let
$$
  S_m = 2\sum_{i=0}^m (-1)^i \binom mi \frac{(m+3)!}{(i+3)!}
  \Bigl[\tbinom{2i+3}{i}\,(3c_i - c_{i+1}) - \tbinom{2i+1}{i-1}\,(3c_{i+1} - c_{i+2})\Bigr] .
$$

*For $n = m + 3$, with sums over all partitions of $n$,*
$$
  \sum_\lambda (f^\lambda)^2\,H(\lambda)\,\Bigl(p_2(\lambda) - \tfrac{n(n-1)}2\Bigr) = \tfrac13\,n(n-1)(n-2)\,S_{n-3} .
$$
*The number $S_m$ is positive for every $m \ge 0$.*

*What it says.* Choose $\lambda$ with probability $(f^\lambda)^2/n!$, the Plancherel measure. Then the mean of $p_2$ is $n(n-1)/2$. So the left side divided by $n!$ is the covariance of $H$ and $p_2$:
$$
  \operatorname{Cov}(H, p_2) = \frac{S_{n-3}}{3\,(n-3)!} > 0 \qquad (n \ge 3) .
$$
So diagrams with a large hook sum tend to have large squared contents.

The mean of $H$ itself is a known alternating sum of the same kind \cite{schachinger2023}.

*Example.* The first values are $S_0, \dots, S_4 = 2, 4, 16, 84, 504$. For $n = 3$ the three partitions have $f = 1, 2, 1$, $H = 6, 5, 6$ and $p_2 = 5, 2, 5$. The left side is $12 - 20 + 12 = 4$, and the right side is $\tfrac13 \cdot 6 \cdot 2 = 4$.
