The new problem has every constraint of the old one plus one constraint for each added block, and nothing else. So a feasible old point becomes a feasible new point as soon as each added block can be satisfied without spending anything on it.

**1.** Extend $u$ by zero: set $v_b = u_b$ for $b \in S_{\mathrm{old}}$ and $v_b = 0$ otherwise, and keep $v_0 = u_0$. Every $v_b$ is non-negative. For $b \in S_{\mathrm{old}}$ the constraint $\mathrm{ok}_b(u_0, u_b)$ is the old one, which holds. For $b \in S_{\mathrm{new}} \setminus S_{\mathrm{old}}$ it is $\mathrm{ok}_b(u_0, 0)$, which holds by hypothesis. So $(u_0, v)$ is feasible for the new problem, and $n\, u_0 \le \sigma_{\mathrm{new}}$ because $\sigma_{\mathrm{new}}$ bounds every feasible objective.

**2.** At $u_b = 0$ the inequality reads $u_0 I - T_b \preceq 0$, that is $u_0 I \preceq T_b$. If $u_0 I + u_b \pi_b - T_b \preceq 0$ for some $u_b \ge 0$, add the positive semidefinite $-u_b \pi_b \preceq 0$ to the left side: $u_0 I - T_b \preceq u_0 I + u_b \pi_b - T_b \preceq 0$. A positive multiplier only makes the constraint harder, so zero is the best choice.

**3.** Add the hypotheses: $s_0 \le s_1$ and $s_2 \le s_3$ are the non-negative increments, and $s_1 < s_2$ follows from $0 \le s_1 - s_0 < s_2 - s_1$. Finally $s_3 - 2s_2 + s_1 = (s_3 - s_2) - (s_2 - s_1) < 0$. $\square$
