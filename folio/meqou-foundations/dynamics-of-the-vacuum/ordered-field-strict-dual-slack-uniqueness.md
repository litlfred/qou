Let $R$ be a linearly ordered field, let $m$ and $n$ be finite index types, let $A \in R^{m \times n}$, $b \in R^m$, and $c \in R^n$, and consider the linear program $\min \{c^\mathsf{T} x : A x = b,\; x \ge 0\}$ with dual slack $s(u) = c - A^\mathsf{T} u$ \cite{farkas1902,kantorovich1939,dvorak-kolmogorov2024}.

Suppose $x^\ast \in R^n$ is primal feasible, $u^\ast \in R^m$ is dual feasible ($s(u^\ast) \ge 0$), strong duality holds with zero gap ($b^\mathsf{T} u^\ast = c^\mathsf{T} x^\ast$), and there exist $i_0 \in n$ and $k_0 \in m$ such that:
1. $s(u^\ast)_i > 0$ strictly for every $i \neq i_0$, and
2. the normalisation entry $A_{k_0, i_0} \neq 0$.

Then every primal-feasible $x \in R^n$ with $c^\mathsf{T} x \le c^\mathsf{T} x^\ast$ satisfies $x = x^\ast$. In particular, $x^\ast$ is the unique global primal minimiser.
