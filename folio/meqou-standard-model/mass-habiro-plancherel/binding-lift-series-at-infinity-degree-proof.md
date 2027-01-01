Let $R_m = 1 + (q-1)q^m + (q-1)q^{2m}$, so $c_n = \prod_{m=0}^{n-1} R_m$. For $m = 0$ we have $R_0 = 2q - 1$, of degree $1$. For $m \ge 1$
$$
  R_m = q^{2m+1} - q^{2m} + q^{m+1} - q^m + 1 ,
$$
and the exponent $2m+1$ is larger than the four others, so $R_m$ has degree $2m+1$. In both cases $\deg R_m = 2m+1$, and $R_m \ne 0$. The ring $\mathbb{Z}[q]$ is a domain, so a product of non-zero polynomials is non-zero and degrees add:
$$
  \deg c_n = \sum_{m=0}^{n-1} (2m+1) = n^2 . \qquad \square
$$
