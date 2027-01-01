The idea is to compute $z_0(1 - z_0) + z_1(1 - z_1)$ in two ways, once from the longitude and once from the meridian.

*(a)* By the first equation all four elements $z_0, z_1, 1 - z_0, 1 - z_1$ are units. So $M$ and $L$ are units. Put $m = M^2$. The second equation is $z_0(1 - z_1) = m^{-1}$, and with the first one $z_1(1 - z_0) = m$. The difference and the sum of these two are
$$
  z_1 - z_0 = m - m^{-1}, \qquad z_0 + z_1 - 2z_0z_1 = m + m^{-1} .
$$
Hence
$$
  z_0(1 - z_0) + z_1(1 - z_1) = (z_0 + z_1 - 2z_0z_1) - (z_1 - z_0)^2 = m + m^{-1} - (m - m^{-1})^2 .
$$
On the other side, $z_0(1 - z_0) = -L$, and then the first equation gives $z_1(1 - z_1) = -L^{-1}$. So
$$
  L + L^{-1} = (m - m^{-1})^2 - m - m^{-1} = m^2 - m - 2 - m^{-1} + m^{-2} .
$$
Multiplying by $Lm^2$ gives $A(L, M) = 0$.

*(b)* Let $x = z_0(1 - z_0)$. The first equation says $z_1(1 - z_1) = x^{-1}$. So the new equation is $L^2 = x^2$, that is $(x + L)(x - L) = 0$. In an integral domain $x = -L$ or $x = L$. In the first case (a) gives $A(L, M) = 0$. In the second case (a), used with $-L$ in place of $L$, gives $A(-L, M) = 0$.

*(c)* At $M^2 = 1$ the coefficient of $L$ is $-(1 - 1 - 2 - 1 + 1) = 2$, so $A = L^2 + 2L + 1$. The polynomial $A$ has the same coefficient $M^4$ at $L^2$ and at $L^0$, which gives the first symmetry. Its coefficients, as polynomials in $M$ of degree at most $8$, do not change when $M^k$ and $M^{8-k}$ are exchanged, which gives the second one. $\square$
