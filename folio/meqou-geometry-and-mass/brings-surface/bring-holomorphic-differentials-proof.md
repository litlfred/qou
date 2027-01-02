A linear form $\sum a_i x_i$ is not a function on the curve, because the coordinates $x$ are only given up to a scale. To make a differential out of it one needs a second factor that scales in the opposite way. This factor is a residue, and it is alternating in the coordinates. That is where the sign comes from.

**The residue.** Near a point of $X$ choose holomorphic coordinates $x(z) \in \mathbb{C}^5$ and write $x'$ for the derivative. The equations, and their derivatives, say that $\sum q(x_i)\, x_i = \sum q(x_i)\, x_i' = 0$ for every polynomial $q$ of degree at most $2$. Take $q = (t - x_k)(t - x_l)$. Only three terms are left in each sum, and eliminating one of them compares two of the minors $x_i x_j' - x_j x_i'$. The result is one number $r$ with
$$
  x_i x_j' - x_j x_i' \;=\; \pm\, r\, (x_l - x_k)(x_m - x_k)(x_m - x_l)
$$
for all orderings $(i, j, k, l, m)$ of the five indices, where $\pm$ is the sign of the ordering.

**It exists and is not zero.** Some three coordinates of each point are different. Otherwise there are at most two values, $b \neq 0$ and $c$, and $\sum (x_i - b)(x_i - c) = 5bc$ gives $c = 0$. But then $\sum x_i$ is a positive multiple of $b$. So one of the products on the right is not $0$, and it defines $r$. The relation for the other orderings follows by cancelling factors of this one product only. So it also holds when the product on the right is $0$, and then the minor is $0$ too. The curve is immersed in $\mathbb{P}^4$, so some minor is not $0$, and hence $r \neq 0$.

**The differentials.** If $x$ is replaced by $g\,x$ with a function $g$, each minor is multiplied by $g^2$ and each product by $g^3$, so $r$ is divided by $g$. Hence $\omega_a = (\sum a_i x_i)\, r\, dz$ does not depend on the choice of the coordinates. It is holomorphic, because near each point $r$ is a minor divided by a product that is not $0$. As $r$ is never $0$, this gives (ii).

**The kernel.** If all $a_i$ are equal, then $\omega_a = 0$, because $\sum x_i = 0$ on the curve. Conversely, if $\omega_a = 0$, then $\sum a_i x_i = 0$ at every point of the curve. The point $(1, \zeta, \zeta^2, \zeta^3, \zeta^4)$ with $\zeta = e^{2\pi i/5}$ is on the curve, and so is every permutation of it. Exchanging the values $\zeta^m$ and $\zeta^n$ at two places $i$ and $j$, and subtracting, gives $(a_i - a_j)(\zeta^m - \zeta^n) = 0$. So all $a_i$ are equal, which is (i). The image has dimension $5 - 1 = 4$. The curve is the intersection of a quadric and a cubic in the $\mathbb{P}^3$ given by $\sum x_i = 0$, so its genus is $4$, and the map is onto.

**The action.** After $\pi$ the coordinates are permuted. The sum $\sum a_i x_i$ becomes the one for $a \circ \pi$. The minors and the products are permuted too, and since the sign of the ordering is part of the definition of $r$, the residue is multiplied by $\operatorname{sgn}(\pi)$. This is (iii). $\square$
