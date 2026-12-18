The [confinement linear program](#prop:confinement-lp) over the normal-form basis of $H_3(q)$ has a dual program, the program of deficit satisfaction. The dual of the primal, with $y_0$ free for the net constraint and $y_i \ge 0$ for the positivity constraints, is:

$$
  \max_y \quad n_{\mathrm{target}} \cdot y_0 \;-\; M \sum_{j=1}^{6} \Bigl(t_j - y_0 - \sum_{i=1}^{6} G_{ij} y_i\Bigr)
$$

subject to:

$$
  y_0 + \sum_{i=1}^{6} G_{ij} y_i \leq t_j
  \quad \forall\, j
$$

$$
  y_i \geq 0 \quad \forall\, i \geq 1
$$

The dual variable $y_0$ is the shadow price of the net constraint. The dual variables $y_i$ are the shadow prices of the Frobenius positivity constraints, and the slack $t_j - y_0 - \sum_i G_{ij} y_i$ is the shadow price of the bound $x_j \ge -M$.

**Where the dual comes from.** Attach a free multiplier $y_0$ to the net constraint, a multiplier $y_i \ge 0$ to each positivity row, and a multiplier $w_j \ge 0$ to each bound $x_j + M \ge 0$. The Lagrangian is stationary in the free variable $x$ exactly when $t = y_0\mathbf{1} + G^{\mathsf T} y + w$. The Gram matrix is symmetric by cyclicity of the trace, $\mathrm{tr}_M(b_i b_j) = \mathrm{tr}_M(b_j b_i)$, so $w_j = t_j - y_0 - \sum_i G_{ij} y_i$, and $w \ge 0$ is the stated dual constraint. The dual objective is the right-hand sides paired with the multipliers, $n_{\mathrm{target}}\,y_0 - M\,\mathbf{1}^{\mathsf T} w$, which is the stated one after substituting $w$.

**What duality adds.** By parts 1 and 2 of the proposition the primal is feasible and its objective is bounded below on the feasible set. The existence theorem of linear programming then gives a primal optimum, and the strong duality theorem gives a dual optimum with the same value \cite{bertsimas1997}. Both steps are the cited general theorems, applied to this program; at $z = q^3/(q^2+1)$ part 3 exhibits the primal optimum directly.

**No separate local minima.** The feasible set is an intersection of half-spaces and one hyperplane, so it is convex, and the objective is linear. If a feasible point $x$ were a local minimum with a feasible $x'$ of smaller objective, the points $x + s(x' - x)$ for small $s > 0$ would be feasible and strictly better than $x$, a contradiction. So every local minimum is global.
