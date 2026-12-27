*Item 1.* Look at the coefficient $c_{ijk}$ of $x^iy^jz^k$, with $i + j + k = 4$. The first sign change multiplies it by $(-1)^{i+j}$ and the second by $(-1)^{j+k}$. Since $2$ is not a zero divisor, an invariant form has $c_{ijk} = 0$ unless $i$, $j$, $k$ have the same parity. They cannot all be odd, because their sum is $4$. So only the exponents $(4,0,0)$, $(2,2,0)$ and their permutations remain. In both cases the cyclic permutation moves the three exponents around, so the three coefficients are equal. Conversely, both forms are symmetric in $x, y, z$ and contain only even powers, so they are invariant under all signed permutations.

*Item 2.* The derivative in $x$ is $2x\,(2x^2 + t(y^2+z^2))$. If all three factors in the brackets vanished, we would have three linear equations for $x^2, y^2, z^2$ whose determinant is $2(t+1)(t-2)^2$. The coordinates in front of the brackets can vanish too, so we go in three steps. Each step uses only multiples of the three equations.

- *All three coordinates.* Multiply the three equations by $yz$, $zx$, $xy$. Solving the linear system gives that $(t+1)(t-2)\,xyz \cdot x^2$ is killed by a power of $2$, and the same for $y^2$ and $z^2$.
- *Two coordinates.* In $xy\,(2x^2 + ty^2 + tz^2) = 0$ and $xy\,(tx^2 + 2y^2 + tz^2) = 0$, multiplied by $x^2$, the terms with $z^2$ are covered by the first step. The two remaining equations have determinant $4 - t^2$, so $xy \cdot x^4$ and $xy \cdot x^2y^2$ are covered.
- *One coordinate.* In $x^5\,(2x^2 + ty^2 + tz^2) = 0$ the last two terms are $x^5y \cdot y$ and $x^5z \cdot z$, which are covered by the second step.

Collecting the factors gives $8(t+1)(t+2)(t-2)^2x^7$ as an explicit combination of the three derivatives. The cyclic permutation gives $y$ and $z$. Over a field in which $2 \ne 0$, and $t \notin \{-1,-2,2\}$, all three coordinates are then $0$, so the curve has no singular point; the same argument applies over every extension of the field. The singular point $(1:1:1)$ and the two factorisations are checked by substitution and by multiplying out. The four lines meet in the six points $(1:\pm1:0)$, $(1:0:\pm1)$, $(0:1:\pm1)$.

*Item 3.* Whether a map fixes the two lines or exchanges them, its square multiplies $v$ by a scalar. The square of the quarter turn is $(x,y,z) \mapsto (-x,-y,z)$, and the square of the cyclic permutation is a cyclic permutation. So for $v = (x,y,z)$ there are scalars $l, m$ with
$$
  -x = lx, \quad -y = ly, \quad z = lz, \qquad y = mx, \quad z = my, \quad x = mz .
$$
From $z = lz$ and $x = mz$ we get $x = lx$, so $2x = x + lx = 0$. Then $2y = m \cdot 2x = 0$ and $2z = m \cdot 2y = 0$. The hypothesis is symmetric in $v$ and $w$, so $2w = 0$ too. $\square$
