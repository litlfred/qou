*Let six strands carry isospin $\tfrac12$ each, and let a braid word $w$ act on $(\mathbb C^2)^{\otimes 6}$ at $q = 1$, where $\sigma_i^{\pm1}$ exchanges the strands $i$ and $i+1$. For $T = 0, 1$ let $P_T$ be the projector on the states in which the strands $1,2,3$ have total isospin $\tfrac12$, the strands $4,5,6$ have total isospin $\tfrac12$, and all six have total isospin $T$. Put $r_T(w) = \operatorname{tr}(P_Tw)/\operatorname{tr}(P_T)$.*

*Let $w$ be a product of the vertices $V_2 = \sigma_2\sigma_3^{-1}$ and $V_3 = \sigma_3\sigma_4^{-1}$, in any order and number.*

*(a) The permutation $\pi$ of $w$ is an even permutation of the strands $2,3,4,5$, and all twelve even permutations occur.*

*(b) The pair $(r_0, r_1)$ depends only on $\pi$:*

| $\pi$ | number | $r_0(w)$ | $r_1(w)$ |
|---|---|---|---|
| $1$ | $1$ | $1$ | $1$ |
| a cycle of three strands | $8$ | $-\tfrac16$ | $\tfrac1{18}$ |
| $(2\,4)(3\,5)$ or $(2\,5)(3\,4)$ | $2$ | $\tfrac16$ | $\tfrac7{18}$ |
| $(2\,3)(4\,5)$ | $1$ | $0$ | $0$ |

*So $r_0(w) \le r_1(w)$ for every such word.*

*(c) For words with other vertices this can fail: $V_3V_4 = \sigma_3\sigma_5^{-1}$ has $r_0 = \tfrac13$ and $r_1 = -\tfrac19$.*

The vertices $V_2$ and $V_3$ are the two that contain the crossing $\sigma_3$ between the two nucleons. If the smaller trace is read as the stronger binding, as for [the interface scalars of two strands](#prop:isospin-singlet-binds-more), then (b) says that no bond built from these two vertices binds the isospin-one pair more strongly than the isospin-zero pair at $q = 1$. Only the order is used here. The logarithm that gives an energy for the interface scalars is not defined for most of these words, because $r_0$ is negative or zero. By (c) the restriction to these vertices is needed. The proposition is about $q = 1$ only.
