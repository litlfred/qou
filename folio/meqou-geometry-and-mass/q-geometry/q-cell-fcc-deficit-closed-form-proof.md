*The setting.* Hyperbolic three-space is the set of points $P$ in $\mathbb{R}^{3} \times \mathbb{R}$ with $\langle P, P\rangle = -1$ and positive last coordinate, for the Lorentz form $\langle\cdot,\cdot\rangle$, and the distance $\ell$ of two points satisfies $\cosh\ell = -\langle P, Q\rangle$. In this model an angle is an angle between vectors: the face angle at $P$ is the angle between the components of $X$ and $Y$ orthogonal to $P$, and the dihedral angle along the edge $PQ$ is the angle between the components of $X$ and $Y$ orthogonal to both $P$ and $Q$. So every angle of a cell is determined by the products of its vertices, and only the products have to be known.

*Two equilateral triangles along an edge.* Let $PQX$ and $PQY$ have all sides $\ell$, put $C = \cosh\ell$, and let $\langle X, Y\rangle = -E$. The component of $X$ orthogonal to $P$ and $Q$ is $X - \tfrac{C}{C+1}(P + Q)$. Its square is $(C-1)(2C+1)/(C+1)$, and its product with the component of $Y$ is $(2C^2 - E(C+1))/(C+1)$. Hence
$$
  \cos\theta = \frac{2C^2 - E(C+1)}{(C-1)(2C+1)} .
$$

*The tetrahedron.* Here $X$ and $Y$ are also at distance $\ell$, so $E = C$ and $\cos\theta_T = C/(2C+1)$.

*The octahedron.* Here $X$ and $Y$ are opposite vertices, and their distance has to be found. Let $V_i, V_i'$, $i = 1, 2, 3$, be the opposite pairs, $D_i = V_i - V_i'$ and $S_i = V_i + V_i'$. All products between different pairs are equal, so the $D_i$ are orthogonal to each other and to every $S_j$, and $\langle S_i, S_j\rangle = -4C$ for $i \neq j$. The $D_i$ have positive square, because opposite vertices are distinct, and each $S_i$ has negative square. Now $S_1 - S_2$ is orthogonal to $D_1, D_2, D_3$ and to $S_3$. These four are orthogonal to each other with non-zero squares, so they span the four-dimensional space, and therefore $S_1 = S_2$. This says that the diagonals have a common midpoint. Then $\langle S_1, S_1\rangle = \langle S_1, S_2\rangle$, that is $-2 - 2E = -4C$, so $E = 2C - 1$ and $\cos\theta_O = -1/(2C+1)$.

*In terms of $q$.* From $\ell = 2\,\bigl|\ln|q|\bigr|$ one gets $2C = q^2 + q^{-2} = [2]_{q^2}$ and $2C + 1 = [3]_q$, which gives the two stated cosines. The cells exist: for the octahedron take the points $(\pm\sqrt{C-1}\,e_i, \sqrt{C})$ for an orthonormal basis $e_i$, and for the tetrahedron four alternate vertices of a cube, suitably scaled.

*The vertex figure.* The same products give the general formula. Let the neighbours $X_0, X_1, \dots$ of a vertex $P$ be a regular $n$-gon about an axis through $P$, and let $G = -\langle X_0, X_1\rangle$ and $E = -\langle X_0, X_2\rangle$. In a regular $n$-gon the short diagonal is $2\cos(\pi/n)$ times the side, which here reads $E - 1 = 4k(G - 1)$ with $k = \cos^2(\pi/n)$. The components of the $X_i$ orthogonal to $P$ have the same length, the angle between consecutive ones is the face angle $\alpha$, and the relation becomes $1 - e = 4k(1 - \cos\alpha)$ for the cosine $e$ of the angle between $X_0$ and $X_2$ seen from $P$. The dihedral angle along $PX_1$ has cosine $(e - \cos^2\alpha)/(1 - \cos^2\alpha)$, and inserting $e$ gives
$$
  \cos\theta = 1 - \frac{4k}{1 + \cos\alpha},
$$
which is Napier's rule $\cos(\alpha/2)\sin(\theta/2) = \cos(\pi/n)$ after the half-angle formulas, both sides being non-negative. For triangular faces $G = C$ and $\cos\alpha = (C^2 - C)/(C^2 - 1) = C/(C+1)$. With $C + 1 = (q^2+1)^2/(2q^2)$ this is $\cos\alpha = (q^4+1)/(q^2+1)^2$, and at $k = 1/4$ and $k = 1/2$ the formula returns the cosines found above: $\cos\alpha/(1 + \cos\alpha) = [2]_{q^2}/(2[3]_q)$ and $(\cos\alpha - 1)/(\cos\alpha + 1) = -1/[3]_q$.

*The deficit.* Since $\cos\theta_O = -1/x$ and $\arccos(-y) = \pi - \arccos y$, write $\theta_O = \pi - a$ with $a = \arccos(1/x)$, and $\theta_T = b = \arccos((x-1)/(2x))$, using $[2]_{q^2} = x - 1$. Then $\delta/2 = a - b$ and

$$
  \cos(a - b) = \frac{x - 1}{2x^2} + \frac{(x+1)\sqrt{(x-1)(3x-1)}}{2x^2},
$$

because $\sin a \sin b = \sqrt{(x^2-1)/x^2}\,\sqrt{(x+1)(3x-1)/(4x^2)}$. Hence $1 - \cos(a-b) = (2x^2 - x + 1 - S)/(2x^2)$ with $S = (x+1)\sqrt{(x-1)(3x-1)}$. Multiplying numerator and denominator by $2x^2 - x + 1 + S = D(x) > 0$ and applying the polynomial identity gives $(x-3)^2/(2D(x))$. Finally $x - 3 = h^2$, and $D(3) = 18 - 3 + 1 + 4 \cdot 4 = 32$.

For the sign, $x - 3 = h^2 > 0$ unless $q = q^{-1}$, that is $q = \pm 1$. When $x > 3$, the inequality $1/x < (x-1)/(2x)$ holds, because clearing the positive denominator $2x$ turns it into $2 < x - 1$. Since $\arccos$ is strictly decreasing on $[-1, 1]$, this gives $a = \arccos(1/x) > \arccos((x-1)/(2x)) = b$, so $\delta/2 = a - b > 0$.

*The arcsine.* The half-angle formula turns $1 - \cos(\delta/2)$ into $2\sin^2(\delta/4)$, so $\sin^2(\delta/4) = h^4/(4D([3]_q))$. Because $0 \le \delta/2 = a - b \le \pi$, the angle $\delta/4$ lies in $[0, \pi/2]$. There the sine is non-negative and the arcsine undoes it, which gives $\delta/4 = \arcsin\bigl(h^2/(2\sqrt{D([3]_q)})\bigr)$. $\square$
