1. Let $\kappa, \iota$ be finite sets, $A \in \mathbb{R}^{\kappa \times \iota}$, $a \in \mathbb{R}^{\kappa}$ and $c \in \mathbb{R}^{\iota}$. If the system $Ax = a$, $x \ge 0$ has a solution and $c^{\top} x$ is bounded below on its solutions, then there are a solution $x$ and a vector $\lambda \in \mathbb{R}^{\kappa}$ with $\lambda^{\top} A \le c$ and $a^{\top} \lambda = c^{\top} x$.
2. An operator-selection LP indexed by a finite set $\Lambda$, with objective $t \in \mathbb{R}^{\Lambda}$, Gram matrix $G \in \mathbb{R}^{\Lambda \times \Lambda}$, net target $n_{\mathrm{target}} \in \mathbb{R}$ and box bound $M \in \mathbb{R}$, that is
$$
  \min\; \sum_i t_i x_i \quad\text{subject to}\quad \sum_i x_i = n_{\mathrm{target}}, \quad G x \ge 0, \quad x_i \ge -M ,
$$
with dual variables $y_0$ (free), $y \ge 0$, $w \ge 0$, dual constraints $y_0 + (G^{\top} y)_j + w_j = t_j$ and dual objective $n_{\mathrm{target}}\, y_0 - M \sum_i w_i$, satisfies the :refterm[finite LP-duality hypothesis]{#lp-duality-hypothesis-class} if and only if it is feasible and its objective is bounded below on the feasible set.

Part 1 is strong duality with attainment: no optimum has to be found first, because the optimal pair comes out of one system of inequalities. Part 2 says that a result proved under the finite LP-duality hypothesis applies to every operator-selection program that has a finite optimum, and to no other.
