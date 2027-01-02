The edge equation is one equation between complex numbers. It is enough to compare absolute values: the absolute value of $p(1 - p)$ is a simple function of $q$ for each placement, and the product of two of them is $1$ only at $q = 1$.

**The absolute values.** Let $z$ be the shape of the ideal $q$-tetrahedron, so $|z|^2 = q^{-1}$ and $(1 + q)(z + \bar z) = 2$. Then
$$
  |1 - z|^2 = 1 - \frac{2}{1 + q} + \frac 1q = \frac{q^2 + 1}{q (1 + q)} .
$$
Let $N_k = |p(1 - p)|^2$ for the $k$-th of the parameters $p = z,\; 1/(1 - z),\; (z - 1)/z$. For these, $p(1 - p)$ is $z(1 - z)$, $-z/(1 - z)^2$ and $(z - 1)/z^2$, so
$$
  N_0 = \frac{q^2 + 1}{q^2 (1 + q)}, \qquad
  N_1 = \frac{q (1 + q)^2}{(q^2 + 1)^2}, \qquad
  N_2 = \frac{q (q^2 + 1)}{1 + q} .
$$
Their product is $1$. Replacing $q$ by $q^{-1}$ exchanges $N_0$ and $N_2$ and leaves $N_1$ alone, so the reflected tetrahedra give no new values.

**One factor.** Each $N_k$ is $1$ only at $q = 1$. Indeed, the numerator minus the denominator is
$$
  -(q - 1)(q^2 + q + 1), \qquad -(q - 1)^2 (q^2 + q + 1), \qquad (q - 1)(q^2 + q + 1)
$$
in the three cases, and $q^2 + q + 1 > 0$.

**Two factors.** If the edge equation holds, then $N_j N_k = 1$ for the two placements $j$ and $k$. If $j = k$, then $N_j = 1$, since $N_j > 0$. If $j \neq k$, then the third value is $1$, since $N_0 N_1 N_2 = 1$. In both cases $q = 1$. The same comparison needs no division: with the denominators cleared, each equation $N_j N_k = 1$ reads $(q - 1)\,P(q) = 0$ or $(q - 1)^2 P(q) = 0$, where $P$ is a polynomial with nonnegative coefficients and $P(q) > 0$. So it holds in every ordered commutative ring.

**The case $q = 1$.** Here $z^2 - z + 1 = 0$, so $z(1 - z) = 1$, and the edge equation holds with $p_0 = p_1 = z$.

**The volume.** The volume of the tetrahedron is $|D(z)|$, where $D$ is the Bloch–Wigner function. By [the theorem on the volume of an ideal tetrahedron](#thm:ideal-tetrahedron-volume), it is at most the volume of the regular one, and it reaches this value only for $z = e^{\pm i \pi/3}$. Both of these numbers have absolute value $1$. Since $|z_q|^2 = q^{-1}$, equality forces $q = 1$, and $z_1 = (1 + i\sqrt 3)/2 = e^{i\pi/3}$ is the regular shape. ∎
