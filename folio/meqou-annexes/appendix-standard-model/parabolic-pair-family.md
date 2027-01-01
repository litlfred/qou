*Volume 0 core:* The ring-theoretic and combinatorial statement below is proved in full particle-free generality in [the parabolic $q$-integer pair family $P_N = [N]_q[N+1]_q$](#meqou-foundations:prop:q-parabolic-pair-family); this block records its Standard Model specialisation.

*Let $R$ be a commutative ring and $q \in R$ a unit. For $N \ge 0$ put $P_N = [N]_q[N+1]_q$. Then:*

1. *For every $N$, $\sum_{m=1}^{N} [2m]_q = P_N$ (`sum_qIntU_even_eq_pairProduct`). This is the quantum Clebsch–Gordan count for $V_N \otimes V_{N+1}$ \cite{kassel1995}.*
2. *For every $N$, $[N+2]_q! = [N]_q! \cdot P_{N+1}$, the index of $H_N(q) \subset H_{N+2}(q)$ (`pairProduct_parabolic`), and $[2]_q \cdot \dim_q \mathrm{Sym}^2_q V_N = P_N$ (`pairProduct_sym2`).*
3. *At $q = 1$, $P_N = N(N+1)$ (`pairProduct_at_one`). If $N(N+1) = M(M+1)$ in $\mathbb N$ then $N = M$ (`pairProduct_index_injective`). If $R$ has characteristic zero, equal values of $P_N$ and $P_M$ at $q = 1$ force $N = M$ (`pairProduct_at_one_injective`).*
4. *The α_EM tree factor $[9]_q[10]_q$ is $P_9 = \sum_{m=1}^{9}[2m]_q$, with value $90$ at $q = 1$ (`alphaEm_tree_is_P9`). The kaon-pion core $[3]_q[4]_q$ is $P_3 = [2]_q + [4]_q + [6]_q$, with value $12$ at $q = 1$ (`mesonCore_is_P3`). In characteristic zero, $P_3 \ne P_9$ at $q = 1$ (`mesonCore_ne_alphaEm_tree`).*

The tree factor of the [conjectural α_EM form](#meqou-empirics:conj:em-coupling-bring-zero-mode) and the [kaon-pion core](#meqou-foundations:prop:meson-qcg-fusion-identity) are therefore two members of one family. These identities are about the factors alone and do not depend on that conjecture. The corpus had item 1 only at $N = 9$ and $N = 3$.

> **Scope.** The index $N$ is selected, not derived. Inside the family, choosing $N$ is the same as choosing the integer $N(N+1)$, that is $90$ or $12$. Nothing here derives $N = 9$ or $N = 3$. No theorem relates the two indices, so $9 = 3^2$ is not claimed to mean anything. No measured value appears.
