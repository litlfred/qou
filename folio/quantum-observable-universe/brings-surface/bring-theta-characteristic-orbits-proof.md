The set $H$ has $256$ elements, so the orbits can be listed. What makes the list meaningful is that $Q$ is invariant, so the two values of $Q$ can be treated separately.

*Invariance.* The action on the second factor is contragredient to the action on the first, so $u \cdot v$ is unchanged. Hence each orbit lies in $\{Q = 1\}$ or in $\{Q = 0\}$.

*Items 1 and 2.* It suffices to use the two generators. The $5$-cycle acts by $(u_0, u_1, u_2, u_3) \mapsto (u_0 + u_1 + u_2 + u_3, u_0, u_1, u_2)$ on the first factor and by $(v_0, v_1, v_2, v_3) \mapsto (v_3, v_0 + v_3, v_1 + v_3, v_2 + v_3)$ on the second. The transposition exchanges the first two entries in both. Starting from four elements with $Q = 1$ and ten with $Q = 0$ and applying the generators until nothing new appears gives lists of the stated sizes. Each list is closed under both generators and they are pairwise disjoint. Since $20 + 20 + 20 + 60 = 120$ and $1 + 3 \cdot 5 + 3 \cdot 10 + 3 \cdot 30 = 136$ are the numbers of elements with $Q = 1$ and $Q = 0$, the lists are all the orbits. A last pass over $H$ counts the elements fixed by the $5$-cycle: none with $Q = 1$ and one with $Q = 0$, which is the orbit of size $1$ (`bring_odd_tritangent_orbits_bdh`, `bring_even_spin_orbits_bdh`).

*Item 3.* The two terms add up to $2^{g - 1} \cdot 2 \cdot 2^g = 2^{2g}$.
