*Let $R$ be a commutative ring with an element $\omega$ such that $\omega^2 - \omega + 1 = 0$, in which $42$ is a unit. Then the equations of degree three of the figure-eight knot, drawn as the closure of $(\sigma_0\sigma_1^{-1})^2$, have a solution. The region $u$ has the charges $\Delta_1$, $\Delta_2/\Delta_1$ and $1/\Delta_2$, with*

| Region | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| $\Delta_1$ | $1$ | $2 - 2\omega$ | $2\omega - 1$ | $2 - \omega$ | $2\omega - 2$ | $\omega$ |
| $\Delta_2$ | $2 - \omega$ | $2 - 3\omega$ | $1 + \omega$ | $3 - 3\omega$ | $\omega$ | $1 - \omega$ |

The regions are numbered as in [the picture of this diagram](#fig:figure-eight-regions). The matrices of the regions are $g_u = h\,\rho(\gamma_u)\,h'$. Here $\rho$ is a parabolic representation in $\mathrm{SL}_2(\mathbb{Z}[\omega])$ plus a trivial summand. We write $u|v$ for the arc with $u$ on its left and $v$ on its right. The meridians are $1 + x\,\xi$ with the following $x$ and $\xi$, and a third coordinate $0$:

| Arcs | $0\vert1$, $2\vert3$ | $1\vert3$, $4\vert5$ | $3\vert5$, $2\vert4$ | $0\vert2$, $1\vert4$ |
|---|---|---|---|---|
| $x$ | $(1, 0)$ | $(0, 1)$ | $(1, 1-\omega)$ | $(1, 1)$ |
| $\xi$ | $(0, 1)$ | $(\omega, 0)$ | $(1, -\omega)$ | $(\omega, -\omega)$ |

and the two fixed matrices are
$$
  h = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 1 & -1 \\ 0 & 0 & 1 \end{pmatrix}, \qquad
  h' = \begin{pmatrix} 1 & 0 & 0 \\ 1 - 2\omega & 1 & 0 \\ 1 - \omega & \omega - 1 & 1 \end{pmatrix} .
$$

**The equation inside the first crossing.** This is the new kind of equation in degree three. The three passes have the values

| Pass | $\alpha$ | $\beta$ | $\nu$ |
|---|---|---|---|
| $(1,2)$ | $\frac{2-\omega}{3}$ | $\frac{1-2\omega}{3}$ | $2$ |
| $(1,3)$ | $1 - 2\omega$ | $\frac{2(1-2\omega)}{3}$ | $\omega$ |
| $(2,3)$ | $2 - \omega$ | $\frac{1+\omega}{2}$ | $\frac{3-\omega}{3}$ |

and the equation $(1 - \beta_{23})(1 - \nu_{13})(1 - \alpha_{12}\nu_{12}) = (1 - \nu_{23})(1 - \nu_{12})\,\nu_{13}\,\beta_{23}$ reads
$$
  \frac{1-\omega}{2}\cdot(1-\omega)\cdot\frac{2\omega-1}{3} \;=\; \frac{\omega}{3}\cdot(-1)\cdot\omega\cdot\frac{1+\omega}{2} .
$$
Both sides are $(2-\omega)/6$, since $(1-\omega)^2 = -\omega$ and $\omega^3 = -1$.

We make no statement about the class of this solution in the Bloch group, or about the other solutions.
