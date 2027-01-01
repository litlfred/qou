*Let $R$ be a commutative ring and $q \in R$ a unit. For a shape $\lambda = (a, b)$ with $a \ge b \ge 0$ and $k \ge 0$ let $J_k(\lambda) = \sum_{x \in \lambda} q^{2k\,c(x)}$, where $c(x)$ is the content of the box $x$. For $m \ge 0$ put $C_m = q^{m+1} + q^{-(m+1)}$. Define polynomials by $D_0 = 2$, $D_1 = X$ and $D_{k+2} = X D_{k+1} - D_k$.*

*(a) For every $k \ge 0$,*
$$
  (q^{2k} - 1)\,J_k(\lambda) + 1 + q^{-2k} = q^{k(a+b-1)}\,D_k(C_{a-b}) .
$$

*(b) Let $R$ be an integral domain, $k \ge 0$ and $q^{2k} \ne 1$. For two shapes $\lambda = (a, b)$ and $\mu = (a', b')$ with at most two rows and the same number of boxes, $J_k(\lambda) = J_k(\mu)$ if and only if $D_k(C_{a-b}) = D_k(C_{a'-b'})$.*

The case $k = 1$ of (a) is part (b) of [the content-sum proposition](#prop:two-row-content-spin-casimir). The polynomial $D_k$ is the Chebyshev polynomial of the first kind in the normalisation $D_k(x + x^{-1}) = x^k + x^{-k}$. Over any commutative ring $R$ in which $q$ and the quantum integers $[1]_q, \dots, [n]_q$ are units, the Jucys–Murphy elements act diagonally with eigenvalues $q^{2c(x)}$ on the standard-tableau basis of the seminormal module of $\lambda$ ([separability of the Hecke algebra](#meqou-foundations:prop:hecke-separable-quantum-integers)). So $J_k(\lambda)$ is the scalar by which the sum of their $k$-th powers acts there. For their product, [the full-twist proposition](#prop:full-twist-two-row-isospin) gives the corresponding formula. At a fixed number $n$ of strands the shape is determined by $a - b$, so these scalars depend only on the isospin in any case. The content of (a) is the explicit form: if $q^{2k} - 1$ is invertible, $J_k(\lambda)$ is a polynomial in the Casimir value $C_{a-b}$, with coefficients that depend only on $q$, $k$ and $n$.
