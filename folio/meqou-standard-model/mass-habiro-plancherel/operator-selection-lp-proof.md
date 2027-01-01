The whole argument rests on one observation: the NF basis contains the identity $b_1 = \mathbf{1}$, so the first row of the Gram matrix is the objective vector, $G_{1j} = \mathrm{tr}_M(\mathbf{1} \cdot b_j) = t_j$. This supplies an explicit dual certificate directly and locates the common optimal value of the two programs. The price, discussed in [the degeneracy of the program](#rem:operator-selection-lp-degeneracy), is that the bound the certificate gives is the constraint $t \cdot x \geq 0$ itself.

**Item 1: the objective is bounded by its own constraint**

The Frobenius constraint at $i = 1$ reads $(Gx)_1 = \sum_j G_{1j} x_j = \sum_j t_j x_j \geq 0$, because $G_{1j} = t_j$. So every feasible $x$ has non-negative objective.

**Item 2: weak duality**

Let $x$ be primal-feasible and $(y_0, y, w)$ dual-feasible. Substitute the dual
equality $t_j = y_0 + \sum_i G_{ij} y_i + w_j$ into the objective and regroup:

$$
  \sum_j t_j x_j
  \;=\; y_0 \sum_j x_j \;+\; \sum_i y_i \,(Gx)_i \;+\; \sum_j w_j x_j
  \;\geq\; n_{\mathrm{target}}\, y_0 \;-\; M \sum_j w_j .
$$

Each term is controlled by one primal constraint: the first by the net
constraint, the second by Frobenius positivity together with $y_i \geq 0$,
the third by the box together with $w_j \geq 0$. Every primal value
therefore bounds every dual value from above.

**Items 3 and 4: the identity-row certificate**

The point $y_0 = 0$, $y = e_1$, $w = 0$ has $y \ge 0$ and $w \ge 0$, and its dual
equality reads $t_j = G_{1j}$, which holds; its dual value is
$n_{\mathrm{target}} \cdot 0 - M \cdot 0 = 0$. This is item 3.

Now let $x^*$ be feasible with $t \cdot x^* = 0$. By item 1 every feasible $x$ has
$t \cdot x \ge 0 = t \cdot x^*$, so $x^*$ is a minimiser and the primal optimum is
$0$, the dual value of the certificate. If $(y_0, y, 0)$ is dual-feasible, weak
duality applied to it and to $x^*$ gives
$n_{\mathrm{target}}\, y_0 \le t \cdot x^* = 0$. This is item 4. $\square$
