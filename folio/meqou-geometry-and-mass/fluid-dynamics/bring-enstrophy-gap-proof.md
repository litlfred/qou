Part 2 follows from part 1. In the Stokes system the pressure term has no vorticity, because $d_1 d_0 = 0$, and $d_1 \Delta_1 = \Delta_2 d_1$. So $\langle \omega, \dot\omega\rangle = -\nu \langle \omega, \Delta_2 \omega\rangle$. Every edge lies on exactly two faces with opposite orientations, so the face sums of $d_1 v$ cancel and $\sum_f \omega_f = 0$. Part 1 applied to $w = \omega$ then gives the bound.

For part 1, put $Y = \Delta_2 - 5$. It is an integer symmetric $24 \times 24$ matrix, and a finite check gives
$$
  (Y^2 - 1)(Y^2 - 5)(Y - 5) = -200\,J ,
$$
where $J$ is the all-ones matrix. On cochains with $\sum_f w_f = 0$ the right side vanishes. So $Y$ is annihilated there by a polynomial whose roots are $\pm 1$, $\pm\sqrt5$ and $5$. These are the possible eigenvalues of $Y$, and $Y + \sqrt5 \ge 0$ at each of them. This is the golden pair $5 \pm \sqrt5$ of [the tree–cotree remark](#rem:bring-tree-cotree) at the bottom of the spectrum.

To avoid any spectral theorem, the proof works directly with the polynomials. The products $(Y^2 - 5)(Y + 1)(Y - 5)$, $(Y^2 - 5)(Y - 1)(Y - 5)$, $(Y^2 - 5)(Y^2 - 1)$ and $(Y^2 - 1)(Y - 5)(Y + \sqrt5)$ are, up to scale, the projections onto the parts of $w$ where $Y$ acts as $1$, $-1$, $5$ and $\sqrt5$. The quadratic form $\langle w, (Y + \sqrt5) w\rangle$ is a combination of the squared lengths of these four vectors, and every coefficient is non-negative because $\sqrt5 \ge 1$. This gives $\langle w, \Delta_2 w\rangle \ge (5 - \sqrt5)\langle w, w\rangle$ using only ring operations and the order.

Equality comes from an explicit eigenvector. There are integer cochains $a$ and $b$ with $\sum_f a_f = \sum_f b_f = 0$, $Y a = -5 b$ and $Y b = -a$. So $w = a + \sqrt5\, b$ is non-zero and satisfies $\Delta_2 w = (5 - \sqrt5)\, w$. $\square$
