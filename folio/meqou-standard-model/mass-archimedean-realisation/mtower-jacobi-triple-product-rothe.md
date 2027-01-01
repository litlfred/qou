*Let $R$ be a commutative ring, and write $\begin{bmatrix} M \\ r \end{bmatrix}_p \in R$ for the Gaussian $q$-binomial polynomial and $(a; p)_N = \prod_{m=0}^{N-1}(1 - a p^m)$ for the finite $q$-Pochhammer product \cite{andrews1976,gasper-rahman-2004}.*

1. *(Finite bilateral Rothe identities.) For every integer $N \ge 0$, in the Laurent polynomial ring $R[x, x^{-1}]$ and in $R[t, t^{-1}]$,*
$$
  \prod_{m=0}^{N-1} (1 + u^{2m+1} x)(1 + u^{2m+1} x^{-1}) = \sum_{r=0}^{2N} u^{(r - N)^2} \begin{bmatrix} 2N \\ r \end{bmatrix}_{u^2} x^{r - N},
$$
$$
  \prod_{m=0}^{N-1} (1 - p^{m+1} t)(1 - p^m t^{-1}) = \sum_{r=0}^{2N} (-1)^{r + N} p^{\binom{r - N + 1}{2}} \begin{bmatrix} 2N \\ r \end{bmatrix}_p t^{r - N}.
$$
2. *(Denominator-free Pochhammer stabilization.) For every $N \ge 0$ and $0 \le r \le 2N$, with $k = r - N$, the product $\begin{bmatrix} 2N \\ r \end{bmatrix}_p (p; p)_N - 1$ is divisible in $R[p]$ by $p^{N - |k| + 1}$.*
3. *(Formal Jacobi triple product.) Passing to formal power series in $(R[x, x^{-1}])[[u]]$ and in $(R[t, t^{-1}])[[p]]$ \cite{andrews1976,garoufalidis-wheeler-modular},*
$$
  \left(\prod_{m \ge 0} (1 + u^{2m+1} x)\right)\left(\prod_{m \ge 0} (1 + u^{2m+1} x^{-1})\right)\prod_{m \ge 1} (1 - u^{2m}) = \sum_{n \in \mathbb{Z}} u^{n^2} x^n,
$$
$$
  (p t; p)_\infty\,(t^{-1}; p)_\infty\,(p; p)_\infty = \sum_{k \in \mathbb{Z}} (-1)^k p^{k(k+1)/2} t^k.
$$

For $q > 1$, $u = q^{-1}$ and real $x > 0$, the two $x$-dependent factors in the symmetric identity of item (3) are the half-line exclusion products $\prod_{m \ge 0}(1 + x\,q^{-(2m+1)})$ and $\prod_{m \ge 0}(1 + x^{-1}q^{-(2m+1)})$, whose logarithms times $h$ are the tower term $F$ of [the radial trace-log proposition](#prop:mtower-radial-trace-log) at $x$ and at $x^{-1}$. By [the product form](#meqou-geometry-and-mass:prop:q-dilogarithm-product-form), $F(y) = -\mathrm{Li}_2^q(-y)$ for $0 \le y < q$, so both identifications hold together when $1/q < x < q$. On that range, multiplying $h\ln$ across item (3) expresses the particle--hole sum $-\mathrm{Li}_2^q(-x) - \mathrm{Li}_2^q(-x^{-1})$ as $h\ln\sum_{n \in \mathbb{Z}} q^{-n^2} x^n - h\ln(q^{-2}; q^{-2})_\infty$, isolating the theta series that governs the $x \leftrightarrow x^{-1}$ inversion duality of the slot functional.
