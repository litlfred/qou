Let $X = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ and $Y = \begin{pmatrix} 1 & 0 \\ -u & 1 \end{pmatrix}$, where $u$ is the root of $u^3 - u^2 + 2u - 1$ with negative imaginary part, and let $\Gamma \subset \mathrm{SL}(2, \mathbb{C})$ be the group they generate. This is the image of [Riley's representation](#prop:ideal-gluing-presentation) of the $5_2$ knot group \cite{riley1972}. Put

$$
  a = -u^2 + u - 1,\quad b = u^2 + 2,\quad c = -3u^2 + 2u - 5,\quad d = -8u^2 + 4u - 14,\quad e = -u^2 + u - 2,
$$

and take the four ideal tetrahedra in $\mathbb{H}^3$ with the ideal vertices

$$
  T_0 = (\infty, a, b, c),\qquad T_1 = (\infty, d, b, e),\qquad T_2 = (\infty, d, e, c),\qquad T_3 = (\infty, c, b, d).
$$

Four faces are common faces of two of them: $(\infty, d, e)$ of $T_1$ and $T_2$, $(\infty, d, c)$ of $T_2$ and $T_3$, $(\infty, d, b)$ of $T_3$ and $T_1$, and $(\infty, b, c)$ of $T_3$ and $T_0$. The remaining eight faces are paired by

| face | goes to | matrix |
|---|---|---|
| $(a, b, c)$ of $T_0$ | $(b, d, e)$ of $T_1$ | $Y X^2 Y X^{-1} Y^{-1}$ |
| $(\infty, a, c)$ of $T_0$ | $(d, b, c)$ of $T_3$ | $Y X Y^{-1} X Y X^{-1} Y^{-1}$ |
| $(\infty, a, b)$ of $T_0$ | $(c, e, \infty)$ of $T_2$ | $Y X Y^{-1} X^{-1}$ |
| $(\infty, b, e)$ of $T_1$ | $(c, d, e)$ of $T_2$ | $Y X Y^{-1}$ |

*Then:*

1. *Give $T_0$ and $T_3$ a shape $z$, and $T_1$ and $T_2$ a shape $w$, with $z$, $1-z$, $w$, $1-w$ units of a commutative ring. The product of the shape parameters is $1$ around every edge of this gluing if and only if*

$$
  w\,(1-z)^2\,(1-w) = 1 \qquad\text{and}\qquad (1-z)\,w^2 = -z .
$$

2. *Let $y = 1 - u$, $\varepsilon = y^2 - y + 1$ and $\theta = -(\varepsilon + \varepsilon^2)$. The tetrahedra $T_0, T_1, T_2, T_3$ have the shapes $\theta, \varepsilon, \varepsilon, \theta$, all with positive imaginary part. The dihedral angles around every edge add up to $2\pi$, and the cusps are complete.*

3. *The matrices of the table generate $\Gamma$. The four tetrahedra overlap in sets of volume zero, and their union is a fundamental domain for the action of $\Gamma$ on $\mathbb{H}^3$. So they form an ideal triangulation of $\mathbb{H}^3/\Gamma$.*

4. *With $f = -2u^2 + 2u - 3$, the three ideal tetrahedra $(\infty, c, b, e)$, $(\infty, a, c, f)$ and $(\infty, b, c, a)$ have the shape $y$. They too overlap in sets of volume zero, and their union is a fundamental domain for $\Gamma$. So $\mathbb{H}^3/\Gamma$ also has an ideal triangulation by three tetrahedra of shape $y$.*
