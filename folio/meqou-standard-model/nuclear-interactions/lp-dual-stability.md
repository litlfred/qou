*Let $x^* \in \mathbb{R}^6$ be an optimum of the operator-selection linear program*

$$
  \min_x \; t^\top x
  \quad\text{subject to}\quad
  \sum_i x_i = n_{\mathrm{target}}, \qquad G x \geq 0, \qquad x \geq 0,
$$

*where $G = (\mathrm{tr}_M(b_i b_j))_{i,j}$ is the Frobenius Gram matrix on the six-element normal-form basis $\{b_i\}_{i=1}^6$ of $H_3(q)$ and $t_i = \mathrm{tr}_M(b_i)$ is the basis trace vector, so that $t^\top x = \mathrm{tr}_M(x)$. Then:*

1. *$x^*$ is :refterm[LP-stable]{#lp-stable}: $Gx^* \geq 0$ in all six channels, which is the test [read channel by channel](#prop:stability-matrix-form) (and $G(x^* + c\,v) = Gx^*$ for every $v \in \ker G$ and $c \in \mathbb{R}$).*
2. *Strong duality holds: there is a dual optimum whose net-constraint shadow price $y_0^*$ satisfies $\mathrm{tr}_M(x^*) = t^\top x^* = y_0^* \cdot n_{\mathrm{target}}$.*

Both parts hold for every Gram matrix $G$ and trace vector $t$. Part 1 is primal feasibility together with linearity along $\ker G$, and part 2 is finite-dimensional linear-programming strong duality. Channel pairings of explicit three-strand elements at the :refterm[aether]{#meqou-annexes:aether} are tabulated in [Table 1](#tbl:lp-dual-stability-table-data).
