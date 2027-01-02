Let $R$ be a commutative ring and $x \in R$. The :defterm[photon-pair coefficient triple]{#photon-pair-coefficient-triple} $(A_k, B_k, C_k) \in R^3$, for $k \geq 0$, is defined by $(A_0, B_0, C_0) = (1, 0, 0)$ and

$$
  (A_{k+1}, B_{k+1}, C_{k+1}) = (C_k,\; A_k + x\,C_k,\; B_k - x\,C_k).
$$

The :defterm[photon-pair transfer matrix]{#photon-pair-transfer-matrix} is

$$
  T_x = \begin{pmatrix} 0 & 0 & 1 \\ 1 & 0 & x \\ 0 & 1 & -x \end{pmatrix},
$$

so that $(A_k, B_k, C_k)^{\top} = T_x^{\,k}\,(1, 0, 0)^{\top}$. It is the matrix of multiplication by $X$ on the basis $1, X, X^2$ of $R[X]/(X^3 - 1 - xX + xX^2)$. Its characteristic polynomial is $(t - 1)(t^2 + (1+x)t + 1)$, and $A_k + B_k + C_k = 1$ for every $k$.

In this chapter $x = h^2$ with $h = q - q^{-1}$, and the triple expands the powers of the chiral vertex $V = \sigma_0\sigma_1^{-1}$ of [the photon](#def:photon).
