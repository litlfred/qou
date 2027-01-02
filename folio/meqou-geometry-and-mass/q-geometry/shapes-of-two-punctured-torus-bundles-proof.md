The matrices $N$ look complicated, but the shapes repeat from both ends. With the repetition most of the equations agree, and the others are short equations for $\alpha$, $\beta$ and $\gamma$. Put $s = 1 - u$.

*(a) The units.* The equation for $u$ gives $u(1 - 3u - u^2) = 1$, so $u$ is a unit. The polynomial $u^3 + 3u^2 - u + 1$ is $4$ at $u = 1$ and at $u = -1$. So $4$ is a multiple of $1 - u$ and of $1 + u$, and both are units. Modulo $1 + u^2$ this polynomial is $-2(1 + u)$, so $1 + u^2$ divides a unit and is a unit. Hence $\alpha$, $\beta = (1 - u)(1 + u)$ and $s$ are units. So are $1 - \alpha = u^2\alpha$, $1 - \beta = u^2$ and $1 - s = u$.

*(a) The equations.* Since $z_1 = z_3$ and $z_4 = z_5$, we add the columns $1, 3$ and the columns $4, 5$ of $N_\mu$. The rows $1$ and $3$ then agree, and so do the rows $4$ and $5$. What is left is
$$
  1 - \alpha = \alpha^{-3}\beta^{-2}s^{-2}, \qquad 1 - \beta = \alpha^{-4}\beta^{-2}s^{-2}, \qquad 1 - s = \alpha^{-2}\beta^{-1}s^{-1} .
$$
The third equation is $u\,\alpha^2\beta s = 1$, that is $u(1 - u^2)(1 - u) = (1 + u^2)^2$. The right side minus the left side is $u^3 + 3u^2 - u + 1 = 0$, so it holds. Therefore $(\alpha^2\beta s)^{-2} = u^2$, and the first two equations are $1 - \alpha = \alpha u^2$ and $1 - \beta = u^2$. Both are true.

*(b) The units.* The equation for $u$ gives $u(1 - 4u - u^2 - 3u^3) = 1$. The polynomial $3u^4 + u^3 + 4u^2 - u + 1$ is $8$ at $u = 1$ and at $u = -1$, and it is $-2u$ modulo $1 + u^2$. So $u$, $1 - u$, $1 + u$ and $1 + u^2$ are units, as before. Put
$$
  c = \frac{1 + 2u^2 + u^3}{u(1 - u)} .
$$
Then $1 + c = \dfrac{1 + u + u^2 + u^3}{u(1 - u)} = \dfrac{(1 + u)(1 + u^2)}{u(1 - u)}$, so $\beta = (1 + c)/2$ and $\beta$ is a unit. Moreover
$$
  2u^2\cdot u^2(1 - u)^2 - (1 + 2u^2 + u^3)\bigl(u(1 - u) - (1 + 2u^2 + u^3)\bigr) = (1 + u^2)(3u^4 + u^3 + 4u^2 - u + 1) = 0,
$$
and division by $u^2(1 - u)^2$ gives $c(1 - c) = 2u^2$. So $c$ and $1 - c$ are units. Now $1 - \beta = (1 - c)/2$, $\gamma = 2 - \beta^{-1} = c/\beta$ and $1 - \gamma = (1 - \beta)/\beta$ are units as well.

*(b) The equations.* Adding the columns with equal shapes, the rows $1, 5$ of $N_\tau$ agree, and so do the rows $2, 4$ and the rows $6, 7$. With $p = \alpha^2\beta^2\gamma s$ the remaining equations are
$$
  1 - \alpha = \alpha\,p^{-2}, \qquad 1 - \beta = \frac{p^{-2}}{\beta\gamma}, \qquad 1 - \gamma = \frac{p^{-2}}{\beta^2\gamma}, \qquad 1 - s = p^{-1} .
$$
The last one is $u\,p = 1$. Since $\beta\gamma = c$, it reads $u(1 - u)\,c\,\beta = (1 + u^2)^2$, and with the formulas for $c$ and $\beta$ it becomes $(1 + 2u^2 + u^3)(1 + u) = 2u(1 - u)(1 + u^2)$. The left side minus the right side is $3u^4 + u^3 + 4u^2 - u + 1 = 0$. So $p^{-2} = u^2$. The first equation is then $1 - \alpha = \alpha u^2$, which is true. The second is $\beta\gamma(1 - \beta) = c(1 - c)/2 = u^2$. The third is $\beta^2\gamma(1 - \gamma) = \beta\gamma(1 - \beta) = u^2$.

*The Bloch group.* Since $N$ is symmetric,
$$
  \sum_iz_i\wedge(1 - z_i) = \sum_{i,j}N_{ij}\,z_i\wedge z_j = 0,
$$
because the terms $(i, j)$ and $(j, i)$ cancel and the terms $z_i\wedge z_i$ are $0$. $\square$

**Remark (not in the Lean files).** The calculation also works backwards. If units $z_i$, $1 - z_i$ solve the equations and repeat as above, then $u = 1 - s$ is a root of the polynomial in question, and the other shapes are the given functions of $u$.
