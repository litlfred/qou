For a partition $\lambda$ of $n$ let $f^\lambda$ be the number of standard tableaux, and let $p_k(\lambda) = \sum_\square c(\square)^k$ be the sum of the $k$-th powers of the contents $c(\square) = j - i$. Let $I(n)$ be the number of permutations $g$ of $n$ letters with $g^2 = 1$, so
$$
  I(0) = I(1) = 1, \qquad I(n) = I(n-1) + (n-1)\,I(n-2) ,
$$
and $I(m) = 0$ for $m < 0$. Write $n^{\underline k} = n(n-1)\cdots(n-k+1)$.

*For every $n \ge 0$, with sums over all partitions $\lambda$ of $n$,*
$$
\begin{aligned}
  \sum_\lambda f^\lambda &= I(n), \\
  \sum_\lambda f^\lambda p_2(\lambda) &= \tfrac12n^{\underline2}\,I(n) + \tfrac13n^{\underline3}\,I(n-3), \\
  \sum_\lambda f^\lambda p_1(\lambda)^2 &= \tfrac12n^{\underline2}\,I(n) + n^{\underline3}\,I(n-3) + \tfrac12n^{\underline4}\,I(n-4), \\
  \sum_\lambda f^\lambda p_4(\lambda) &= \tfrac16n^{\underline2}(4n-5)\,I(n) + \tfrac13n^{\underline3}(3n-4)\,I(n-3) + n^{\underline4}\,I(n-4) + \tfrac15n^{\underline5}\,I(n-5), \\
  \sum_\lambda f^\lambda p_2(\lambda)^2 &= \tfrac1{12}n^{\underline2}(3n^2+n-8)\,I(n) + \tfrac13n^{\underline3}(n-2)(n+4)\,I(n-3) + 2n^{\underline4}\,I(n-4) + n^{\underline5}\,I(n-5) + \tfrac49n^{\underline6}\,I(n-6) .
\end{aligned}
$$

*What they are for.* They give the sum of all [$q$-dimensions](#prop:q-hook-product-divides-q-factorial) near $q = 1$. With $q = e^{\hbar}$, the second sum gives
$$
  \sum_\lambda\dim_q(\lambda) = I(n) + \frac{\hbar^2}{18}\,n^{\underline3}\bigl(I(n) - I(n-3)\bigr) + O(\hbar^4) .
$$
For $n = 3$ the left side is $2 + q + q^{-1}$, and the right side is $4 + \hbar^2 + O(\hbar^4)$. The term with $\hbar^4$ needs all five sums. The first sum is also in [the block on content generating functions](#prop:content-genfun-palindromic).
