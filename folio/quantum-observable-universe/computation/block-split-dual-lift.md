*Let $R$ be an ordered commutative ring and $B$ a set of blocks. A **block-split dual problem** on a finite set $S \subseteq B$ of blocks is given by one constraint $\mathrm{ok}_b(u_0, u_b)$ for each block $b$, a weight $n \in R$, and the problem*

$$
  \text{maximise } n\, u_0
  \quad\text{subject to}\quad
  u_b \ge 0 \text{ for all } b,
  \qquad \mathrm{ok}_b(u_0, u_b) \text{ for all } b \in S .
$$

*Take two such problems with the same constraints $\mathrm{ok}_b$ and the same weight $n$, one on $S_{\mathrm{old}}$ and one on $S_{\mathrm{new}}$, and let $\sigma_{\mathrm{new}}$ bound $n\, v_0$ above at every feasible point $(v_0, v)$ of the second (for instance, its optimum). Then:*

1. ***(Dual lift)** If $(u_0, u)$ is feasible for the problem on $S_{\mathrm{old}}$, and every block $b \in S_{\mathrm{new}} \setminus S_{\mathrm{old}}$ accepts $u_0$ with multiplier zero, $\mathrm{ok}_b(u_0, 0)$, then $n\, u_0 \le \sigma_{\mathrm{new}}$. In particular the optimum cannot fall when blocks are added.*
2. ***(Zero multiplier is best on a matrix block)** When the constraint on block $b$ is the matrix inequality $u_0 I + u_b \pi_b - T_b \preceq 0$ with $\pi_b \succeq 0$, as in the [confinement semidefinite program](#prop:confinement-sdp), it holds at $u_b = 0$ exactly when $u_0 I \preceq T_b$, and if it holds at some $u_b \ge 0$ then it already holds at $u_b = 0$. So the condition on the new blocks in item 1 is $u_0 I \preceq T_b$.*
3. ***(A peak in the increments)** If $s_0, s_1, s_2, s_3 \in R$ have non-negative increments $s_1 - s_0 \ge 0$ and $s_3 - s_2 \ge 0$, and the middle increment is strictly larger than both, then $s_0 \le s_1 < s_2 \le s_3$ and $s_3 - 2 s_2 + s_1 < 0$.*
