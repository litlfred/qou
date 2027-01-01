*Let $R$ be a commutative ring and $q \in R^\times$ a unit. For every integer $N \ge 0$ put $P_N = [N]_q[N+1]_q$. Then:*

1. *For every $N \ge 0$, $\sum_{m=1}^{N} [2m]_q = P_N$ (`sum_qIntU_even_eq_pairProduct`), matching the quantum Clebsch--Gordan sum for $V_N \otimes V_{N+1}$ \cite{kassel1995}.*
2. *For every $N \ge 0$, $[N+2]_q! = [N]_q! \cdot P_{N+1}$ (the parabolic index of $H_N(q) \subset H_{N+2}(q)$, `pairProduct_parabolic`), and $[2]_q \cdot \dim_q \mathrm{Sym}^2_q V_N = P_N$ (`pairProduct_sym2`).*
3. *At $q = 1$, $P_N = N(N+1)$ (`pairProduct_at_one`). If $N(N+1) = M(M+1)$ in $\mathbb{N}$ then $N = M$ (`pairProduct_index_injective`). If $R$ has characteristic zero, equal values of $P_N$ and $P_M$ at $q = 1$ force $N = M$ (`pairProduct_at_one_injective`).*
4. *In particular, $P_9 = [9]_q[10]_q = \sum_{m=1}^{9}[2m]_q$ takes the value $90$ at $q = 1$, and $P_3 = [3]_q[4]_q = [2]_q + [4]_q + [6]_q$ takes the value $12$ at $q = 1$; in characteristic zero, $P_3|_{q=1} \ne P_9|_{q=1}$.*

> **Scope.** The index $N$ is selected, not derived. Inside the family, choosing $N$ is the same as choosing the integer $N(N + 1)$ (such as $90$ for $N = 9$ or $12$ for $N = 3$). Nothing here derives $N = 9$ or $N = 3$. No theorem relates the two indices, so $9 = 3^2$ is not claimed to mean anything. No measured value appears.
