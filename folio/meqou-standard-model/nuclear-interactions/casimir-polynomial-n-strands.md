*Let $R$ be a commutative ring and $q \in R$ a unit such that $q^a - 1$ is a unit for every integer $a \ne 0$. For $m \in \mathbb{Z}$ put $c_m = q^{m+1} + q^{-(m+1)}$. Let $C_n$ be the operator of [the first proposition](#prop:jucys-murphy-sum-is-casimir) on $V^{\otimes n}$, $V = R^2$, and let $J = L_1 + \dots + L_n$ be the sum of the Jucys–Murphy elements. Then for every $n \ge 0$*
$$
  \prod_{0 \le k \le n/2} (C_n - c_{n-2k}) = 0 .
$$

*The differences $c_{n-2k} - c_{n-2l}$, $k \ne l$, are units. So the operators*
$$
  p_k = \prod_{l \ne k} \frac{C_n - c_{n-2l}}{c_{n-2k} - c_{n-2l}} \qquad (0 \le k,\, l \le n/2)
$$
*satisfy $p_kp_l = 0$ for $k \ne l$, $p_k^2 = p_k$, $\sum_k p_k = 1$, and*
$$
  C_n\,p_k = c_{n-2k}\,p_k, \qquad J\,p_k = \Bigl(\sum_{x \in (n-k,\,k)} q^{2c(x)}\Bigr)\,p_k ,
$$
*where $c(x)$ is the content of the box $x$ of the shape $(n-k, k)$.*

The unit condition on $q^a - 1$ holds over $\mathbb{Z}[q, q^{-1}]$ localised at the cyclotomic polynomials (and whenever every nonzero scalar of $R$ is invertible and $q$ is not a root of unity). The operator $p_k$ is the projection on the part of $V^{\otimes n}$ with isospin $T = n/2 - k$. In a decomposition of $V^{\otimes n}$ into irreducible modules this is the sum of all copies of the module of highest weight $n - 2k$. Here the projections are found without such a decomposition. Each of them is a polynomial in the Casimir, and by the first proposition also a polynomial in the braid element $J$ with coefficients in $R$. The last formula says that $J$ takes on each part the value that belongs to the Young shape $(n-k, k)$, which [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) pairs with it.
