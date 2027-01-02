The idea is that each step of $\star$ moves a monomial past its complement, and each inversion met on the way contributes a factor $(-q)^{-1}$. Going there and back meets every pair of indices once, so the two steps together contribute $(-q)^{-k(n-k)}$. Classically only the sign of this factor survives.

For item 1, write a form as $\gamma = \sum_J \gamma_J x_J$. Pairing with $\alpha = (-q)^{-\mathrm{inv}(J^c,J)}\,x_{J^c}$ picks out the single term $\gamma_J$, because $x_{J^c}$ pairs only with $x_J$ and the factor $(-q)^{\mathrm{inv}(J^c,J)}$ is a unit. So $\alpha\wedge\gamma = 0$ for all $\alpha$ forces every $\gamma_J = 0$. The formula $\star x_I = g_I(-q)^{-\mathrm{inv}(I,I^c)}x_{I^c}$ satisfies the defining identity: pairing $x_I$ with it gives $(-q)^{\mathrm{inv}(I,I^c)}\cdot g_I(-q)^{-\mathrm{inv}(I,I^c)} = g_I$, and every other monomial pairs to zero on both sides. Uniqueness follows from non-degeneracy. If two maps satisfy the identity, their difference pairs to zero with every $\alpha$.

For item 2, apply the formula twice. Since $(I^c)^c = I$,
$$
\star\star x_I = g_I\, g_{I^c}\,(-q)^{-\mathrm{inv}(I,I^c)-\mathrm{inv}(I^c,I)}\, x_I .
$$
The key count is $\mathrm{inv}(I,J)+\mathrm{inv}(J,I) = |I|\,|J|$ for disjoint $I$ and $J$. Every pair $(i,j)\in I\times J$ has either $j<i$ or $i<j$, since $i \ne j$. The pairs with $i<j$ correspond, by swapping, to the inversions of $(J,I)$. With $|I| = k$ and $|I^c| = n-k$ this gives the exponent $-k(n-k)$. The criterion for $\star^2 = \mathrm{id}$ follows by testing on the form whose coefficients are all $1$, using that $(-q)^{-k(n-k)}$ is a unit.

Item 3 is item 2 at $q = 1$ and $g = 1$. For item 4, $k(n-k) = 4$ is even, so $(-q)^{-4} = q^{-4}$.
