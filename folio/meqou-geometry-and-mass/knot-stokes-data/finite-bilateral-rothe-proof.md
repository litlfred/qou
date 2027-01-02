The idea is that both halves of the product are one product of $2N$ factors, read from its middle.

*One-sided identity.* For $a, b$ in a commutative ring and $M \ge 0$,
$$
  \prod_{j=0}^{M-1} (a + p^j b) = \sum_{r=0}^{M} p^{\binom r2} \begin{bmatrix} M \\ r \end{bmatrix}_p a^{M-r}\, b^r .
$$
This is by induction on $M$. Split off the factor $a + b$ with $j = 0$. The other $M - 1$ factors are the same product with $p\,b$ in place of $b$. The coefficients combine by the Pascal rule $\begin{bmatrix} M \\ r \end{bmatrix}_p = \begin{bmatrix} M-1 \\ r-1 \end{bmatrix}_p + p^r \begin{bmatrix} M-1 \\ r \end{bmatrix}_p$ and $\binom{r-1}{2} + (r-1) = \binom r2$.

*Reading from the middle.* It is enough to prove the identity over $\mathbb{Z}[p]$ with $p$ a variable, because both sides are then carried to $R$ by a ring homomorphism. Take $M = 2N$, $a = p^N$ and $b = -p\,t$. The factors with $j = N + i$ are $p^N (1 - p^{i+1} t)$. The factors with $j = N - 1 - m$ are $p^{N-m}(p^m - t) = -p^{N-m}\,t\,(1 - p^m t^{-1})$. So the product is $(-1)^N p^{N^2 + N(N+1)/2}\, t^N$ times the left side of the lemma.

The sum is $\sum_r (-1)^r p^{\binom r2 + N(2N-r) + r} \begin{bmatrix} 2N \\ r \end{bmatrix}_p t^r$. A power of $p$ is not a zero divisor here, so it can be cancelled, and
$$
  \tbinom r2 + N(2N - r) + r - N^2 - \tfrac{N(N+1)}{2} = \tbinom{r - N + 1}{2}
$$
gives the stated exponents. $\square$
