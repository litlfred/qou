*Let $n \geq 2$, let $\{b_1, \ldots, b_d\}$ be a free generating family of $H_n(q)$ (the reduced-word family, with $d = n!$), let $t_i = \mathrm{tr}_M(b_i)$ be the Markov traces, let $G_{ij} = \mathrm{tr}_M(b_i \cdot b_j)$ be the $d \times d$ Frobenius Gram pairing, and let $n_{\mathrm{target}} \in \mathbb{R}_{>0}$ be a target net value. Consider the linear program*

$$
  \min_{x \in \mathbb{R}^d} \quad \sum_{i=1}^{d} t_i \, x_i
$$

*subject to:*

$$
  \sum_{i=1}^{d} x_i = n_{\mathrm{target}}
  \qquad (\text{net constraint})
$$

$$
  \sum_{j=1}^{d} G_{ij}\, x_j \geq 0
  \quad \forall\, i \in \{1, \ldots, d\}
  \qquad (\text{Frobenius positivity})
$$

$$
  x_i \geq -M \quad \forall\, i
  \qquad (\text{boundedness})
$$

*where $M > 0$ is a constant large enough to ensure boundedness of the feasible polyhedron. With multipliers $y_0$ (free) for the net constraint, $y_i \ge 0$ for the Frobenius constraints and $w_i \ge 0$ for the box, a dual point $(y_0, y, w)$ is feasible when $y_0 + \sum_i G_{ij}\, y_i + w_j = t_j$ for every $j$. Then:*

1. *every feasible $x$ has $\sum_j t_j x_j \ge 0$;*
2. *(weak duality) for every feasible $x$ and every dual-feasible $(y_0, y, w)$,
   $n_{\mathrm{target}}\, y_0 - M \sum_j w_j \le \sum_j t_j x_j$;*
3. *the point $(y_0, y, w) = (0, e_1, 0)$ is dual-feasible, with dual value $0$;*
4. *if some feasible $x^*$ has $\sum_j t_j x^*_j = 0$, then $x^*$ is a minimiser, the
   primal optimum equals the dual value $0$ of the certificate in 3, and every
   dual-feasible point with $w = 0$ has $n_{\mathrm{target}}\, y_0 \le 0$.*

*Items 1–4 use only that the generating family contains the identity, $b_1 = \mathbf{1}$, and they hold with the reals replaced by any ordered commutative ring.*

**Dual program (demand pricing)**

The primal variable $x$ is free apart from the box $x_i \ge -M$, so the
dual constraints are equalities. With multipliers $y_0$ (free) for the
net constraint, $y_i \ge 0$ for the Frobenius constraints and
$w_i \ge 0$ for the box, the dual is:

$$
  \max_{y_0,\, y,\, w} \quad n_{\mathrm{target}} \cdot y_0 - M \sum_{i=1}^{d} w_i
$$

*subject to:*

$$
  y_0 + \sum_{i=1}^{d} G_{ij}\, y_i + w_j \;=\; t_j
  \quad \forall\, j \in \{1, \ldots, d\}
$$

$$
  y_i \geq 0, \quad w_i \geq 0 \quad \forall\, i
$$

If no box constraint is active at the optimum, then $w^* = 0$ and the
dual reduces to:

$$
  \max_{y_0, \, y \geq 0} \quad n_{\mathrm{target}} \cdot y_0
$$

*subject to:*

$$
  y_0 + \sum_{i=1}^{d} G_{ij}\, y_i \;=\; t_j
  \quad \forall\, j \in \{1, \ldots, d\}
$$

The inequality form $y_0 + \sum_i G_{ij} y_i \le t_j$ is the dual of the
program with $x \ge 0$, not of this one. Because $G_{1j} = t_j$ for
$b_1 = 1$, the point $y_0 = 0$, $y = e_1$, $w = 0$ is dual-feasible with
value $0$ (item 3).

