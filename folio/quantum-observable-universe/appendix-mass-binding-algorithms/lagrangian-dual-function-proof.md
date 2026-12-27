Everything rests on one observation: $g$ is the minimum of the finitely many affine functions $\ell_i(\mu) = c_i - \mu \cdot x_i$, so it lies below each of them and touches one of them at every point.

*Part 1.* A minimum over a finite set is at most each of its members, which is the inequality, and it is attained by some member because $\iota$ is finite and nonempty; that member is active.

*Part 2.* Fix $i$. Because $a + b = 1$ one may write $c_i = a c_i + b c_i$, and the dot product is linear, so
$$
  \ell_i(a \mu + b \nu) = a\, \ell_i(\mu) + b\, \ell_i(\nu) .
$$
By part 1, $\ell_i(\mu) \ge g(\mu)$ and $\ell_i(\nu) \ge g(\nu)$; multiplying by $a \ge 0$ and $b \ge 0$ preserves these inequalities in an ordered ring, so $\ell_i(a\mu + b\nu) \ge a\,g(\mu) + b\,g(\nu)$. This holds for every $i$, so it holds for the minimum $g(a\mu + b\nu)$.

*Part 3.* Since $i$ is active at $\mu$, the affine function $\ell_i$ touches $g$ at $\mu$, and it lies above $g$ everywhere. Its slope is $-x_i$:
$$
  g(\nu) \le \ell_i(\nu) = c_i - \mu \cdot x_i - (\nu - \mu) \cdot x_i = g(\mu) + (\nu - \mu) \cdot (-x_i) .
$$
Taking $\nu = \mu^\star$ and moving $g(\mu)$ across gives the first consequence; if $g(\mu^\star) - g(\mu) > 0$, the right-hand side is at least a positive number, which is the second.

*Part 4.* Write $e = \mu - \mu^\star$, so that $\mu + s d - \mu^\star = e + s d$. Expanding the dot product, which is bilinear and symmetric,
$$
  (e + s d) \cdot (e + s d) = e \cdot e + 2 s\, (e \cdot d) + s^2\, (d \cdot d) .
$$
It suffices to show $2 s (e \cdot d) + s^2 (d \cdot d) = s\,\bigl(2 (e \cdot d) + s (d \cdot d)\bigr) < 0$, and since $s > 0$ it suffices that the bracket is negative. By the first consequence in part 3, $g(\mu^\star) - g(\mu) \le (\mu^\star - \mu) \cdot d = -(e \cdot d)$, so $2 (e \cdot d) \le -2\,(g(\mu^\star) - g(\mu))$. Adding the step hypothesis $s (d \cdot d) < 2\,(g(\mu^\star) - g(\mu))$ gives $2 (e \cdot d) + s (d \cdot d) < 0$. Geometrically, part 3 makes $d$ point into the half-space towards $\mu^\star$, and the bound on $s$ keeps the step short enough not to overshoot.

*Part 5.* For $\nu \in \mathcal{C}_i$ one has $\ell_i(\nu) < \ell_j(\nu)$ for every $j \ne i$, and trivially $\ell_i(\nu) \le \ell_i(\nu)$, so $\ell_i(\nu)$ is at most every $\ell_j(\nu)$ and hence at most their minimum $g(\nu)$. Together with $g(\nu) \le \ell_i(\nu)$ from part 1 this gives equality, so $i$ is active at $\nu$.
