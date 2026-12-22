Write $u = q^{-1}$ and $b = [2]_q^{-1}$. Every entry identity is a polynomial identity in $q, u, b$ modulo $qu = 1$ and $(q+u)b = 1$.

(1) The quadratic relation and the braid relation are checked entrywise. The determinant is $-(1 + [3]_q)b^2 = -[2]_q^2 b^2 = -1$, because $[2]_q^2 = 1 + [3]_q$.

(2) $\sigma_1^{-1} = \sigma_1 - h$, and $V = \sigma_0(\sigma_1 - h)$ is computed entrywise.

(3) Write $X, Y$ for off-diagonal matrices and $D$ for a diagonal one. The products $XY$ and $YX$ are diagonal, and $DX - XD$ is off-diagonal; the triple bracket follows from these two facts. The $\mathfrak p$ parts are read off the matrices.

(4) $V_{01}V_{10} = -q[3]_q\,q^{-1}\,b^2 = -[3]_q b^2$, and $[3]_q b^2 = ([2]_q^2 - 1)b^2 = 1 - b^2$. Next, $\mathrm{tr}_M(P_+) = b(z + u) = b(q + u) - b^2 = 1 - b^2$. Finally, $\kappa_4 = -b\,u\,(q^2 + 1 - qb) = -b(q + u - b) = -(1 - b^2)$, using $q^2 + 1 = q(q+u)$. The basis formula is a polynomial identity: $\operatorname{tr}(\sigma_0 M) + u\operatorname{tr}M = (q+u)M_{00}$ and $q\operatorname{tr}M - \operatorname{tr}(\sigma_0 M) = (q+u)M_{11}$. The Chebyshev identity follows by induction from $[n+2] = (q+u)[n+1] - [n]$.

(5) $\operatorname{tr}\sigma_0 = \operatorname{tr}\sigma_1 = h$. On a one-dimensional representation the generators act by commuting units $x, y$ with $xyx = yxy$. Then $xy(x - y) = 0$, hence $x = y$.
