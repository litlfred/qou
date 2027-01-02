Let $K_p$ be the twist knot of [the formula for coloured Jones polynomials](#thm:coloured-jones-twist-knots). Its state sum can be written as a double sum \cite{masbaum2003} with the terms
$$
  S(n, k) = (-1)^k\,q^{pk(k+1) + k(k-1)/2}\,(1 - q^{2k+1})\,q^n\,\frac{(q)_n^3}{(q)_{n+k+1}\,(q)_{n-k}}, \qquad (q)_m = \prod_{j=1}^m(1 - q^j), \quad n \ge k \ge 0 .
$$
Here $q$ is the square of the $q$ on that page. For generic $q$ the sum $c_n(q) = \sum_{k\le n}S(n, k)$ is a Laurent polynomial in $q$. If $q$ is a primitive $N$-th root of unity, then $J_{K_p}(N)/[N] = \sum_{n<N}c_n(q)$. A single term with $n + k + 1 \ge N$ has a pole there, and only the sum over $k$ has a value.

Put $X = q^n$ and $Y = q^k$, and let $q \to 1$ with $X$ and $Y$ fixed, where $X, Y \ne 0$, $XY \ne 1$, $X \ne Y$ and $Y^2 \ne 1$. The limits of the quotients $S(n+1, k)/S(n, k)$ and $S(n, k+1)/S(n, k)$ are both equal to $1$ exactly when
$$
  (1 - X)^3 = (1 - XY)\Bigl(1 - \frac XY\Bigr), \qquad -Y^{2p+1}\Bigl(1 - \frac XY\Bigr) = 1 - XY .
$$

*Let $F$ be a field and $p$ an integer. Let $X, Y \in F$ be non-zero with $XY \ne 1$ and $X \ne Y$, and suppose that they solve these two equations. Let*
$$
  \beta = 3[X] - [XY] - [X/Y]
$$
*in the [pre-Bloch group](#meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class) of $F$. The Bloch group is the kernel of $\delta$.*

*(a) In the exterior square of $F^\times$ we have $\delta(\beta) = (-1)\wedge Y$, where $\delta[z] = z\wedge(1 - z)$.*

*(b) So $2\beta$ lies in the Bloch group of $F$. If $Y$ is a square in $F$, then $\beta$ lies in the Bloch group. This holds for every solution when $F$ is algebraically closed.*

*(c) Let $p = 2$, the knot $5_2$, and let $5 \ne 0$ in $F$. If $t^3 - t^2 + 2t - 1 = 0$, then $X = 1 + t$, $Y = t$ is a solution, and $\beta$ lies in the Bloch group of $F$.*

The point is that the terms of the state sum give the equations and the class. No triangulation of the complement is used. For $5_2$ the cubic is that of [the class from three ideal tetrahedra](#meqou-foundations:prop:pre-archimedean-five-two-bloch-class), with $y = 1 - t$. That $\beta$ is equal to that class is not claimed.

*A solution to leave out.* For every $p$ the pair $Y = -1$, $X = 1 \pm 2i$ solves the two equations over the complex numbers, and (a) and (b) hold for it. But it does not come from the state sum: for $Y^2 = 1$ the factor $(1 - q^{2k+3})/(1 - q^{2k+1})$ in the second quotient tends to $3$ and not to $1$.

*A numerical check (not proved).* Apply the Bloch–Wigner function to $\beta$ and take the largest value over all complex solutions with $Y^2 \ne 1$. To four decimals this gives $2.0299$ for $p = -1$, $2.8281$ for $p = 2$, $3.1640$ for $p = -2$ and $3.3317$ for $p = 3$. These are the hyperbolic volumes of the complements of $4_1$, $5_2$, $6_1$ and $7_2$. For $p = 1$, the trefoil, which is not hyperbolic, it gives $0$.
