*Let $R$ be a commutative ring, $q \in R$ a unit, and $p = q^{-2}$. Put $\{k\} = q^k - q^{-k}$ and $(p)_k = (1-p)(1-p^2)\cdots(1-p^k)$. A **tile** is a function $f \colon \mathbb{Z} \to R$ with $f(0) = 1$ and $(1-p^k)\,f(k) = f(k-1)$ for all $k$; so $(p)_k\, f(k) = 1$ for $k \ge 0$, and $f(k) = 0$ for $k < 0$. Let $j, r, n \ge 0$ be integers such that $\{1\}\cdots\{n\}$ is a unit, and let $a \in \mathbb{Z}$.*

*Two strands come in with the states $r$ and $j$ and go out with $r + n$ and $j + n$, where the state $r$ is counted from the highest one. For two strands of the same colour, with highest weight $a$, the term in which $n$ quanta pass in the standard formula for the R-matrix of $U_q(\mathfrak{sl}_2)$ \cite{kassel1995} has, up to a constant that depends only on $a$, the coefficient*
$$
  q^{-2(r+n)(j+n) + a(r + j + 2n)}\; q^{n(n-1)/2}\;
  \frac{\{j+1\}\cdots\{j+n\}\;\{r+1\}\cdots\{r+n\}}{\{1\}\cdots\{n\}} .
$$
*With $t(k) = k(k+1)/2$, it is equal to*
$$
  q^{\,t(j) + t(r) - t(j+n) - t(r+n)}\; q^{\,a(r+j+2n) + n}\;\cdot\; p^{\,jr}\,(p)_{j+n}\,(p)_{r+n}\; f(j)\,f(r)\,f(n) .
$$

The first power of $q$ disappears in the basis $q^{-t(k)} v_k$. The exponent of the second is linear in the charges. What is left is one phase, $p^{jr}$, and five tiles: $f(j)$, $f(r)$, $f(n)$ upright, and $(p)_{j+n}$, $(p)_{r+n}$ upside down.
