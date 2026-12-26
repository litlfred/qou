*Let $A$ be a ring and $h \in A$ central.*

1. *If $J = 1 + hX$ and $T^2 = 1 + hT$, then $TJT = 1 + h(T + TXT)$.*
2. *For every list $T_{m-1}, \dots, T_1$ of elements with $T_i^2 = 1 + hT_i$, the nested conjugate $J_m = T_{m-1} \cdots T_1 \cdot 1 \cdot T_1 \cdots T_{m-1}$ satisfies $J_m = 1 + h X_m$ for some $X_m \in A$, given by $X_1 = 0$ and $X_{m+1} = T_m + T_m X_m T_m$.*
3. *(Leading symbol.) In the integer group algebra of the permutations of $\mathbb N$, let $s_m$ be the transposition $(m, m{+}1)$ and $L_m = \sum_{i < m} (i, m)$ the additive Jucys--Murphy element ($0 \le i < m$, so $L_0 = 0$). Then $s_m + s_m L_m s_m = L_{m+1}$ for every $m$.*

So the multiplicative Jucys--Murphy element $J_m$, whose image in the symmetric group is the identity, departs from $1$ at order at least one in $h = q - q^{-1}$, for every $m$. Setting $h = 0$ sends each $T_i$ to the transposition $s_i$, and part 3 says that the step $X \mapsto T_m + T_m X T_m$ then becomes the recursion $L_{m+1} = s_m + s_m L_m s_m$ of the classical additive elements $L_m = \sum_{0 \le i < m} (i, m)$ of Jucys (1974) and Murphy (1981), which starts at $L_0 = 0$ (index the generators from $T_0 \mapsto s_0$). The Lean proves this one-step identity; the specialisation $h = 0$, $T_i \mapsto s_i$ is the reading. No archimedean input is used.
