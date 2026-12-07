**Conjecture.** Let an edge of the tetrahedral complex lie in $t_e$ completed tetrahedra, and let $z_D = q^3/(q^2+1)$ be the Markov weight. The edge carries the share
$$s \;=\; \begin{cases} z_D, & t_e \le 1,\\[2pt] \tfrac12, & t_e \ge 2,\end{cases}$$
of its pair weight.

The two values agree at $q = 1$, where $z_D = \tfrac12$, so the rule is constant in the classical limit and the jump $z_D - \tfrac12 = (q-1)(2q^2+q+1)/\bigl(2(q^2+1)\bigr)$ is a pure $q$-effect. The jump from the bulk value to $z_D$ at one cell is not derived from a trace rule; it is a count-based reading. On the 2548 AME2020 nuclei with positive binding it lowers the weighted binding error of the production complex from $4.56\%$ to $2.14\%$ (mean $6.11\%$ to $3.25\%$) and the ${}^4\mathrm{He}$ error from $-28.7\%$ to $-23.7\%$.

Lean: class `OneCellEdgeShareRule` with the theorems `share_eq_ite`, `share_unique`, `jump_mul`, `zD_eq_half_iff`, `share_at_q_one` in [`OneCellEdgeShareRule.lean`](../lean/QOU/Core/OneCellEdgeShareRule.lean).
