*Volume 1 core:* The ring-theoretic and geometric statement below is proved in full particle-free generality in [the $S_5$ involution sign separation and torus-scale rigidity proposition](#meqou-geometry-and-mass:prop:s5-swap-sign-and-torus-scale-rigidity); this block records its Standard Model specialisation.

*Work with permutations of five strands, $\mathrm{Perm}(\mathrm{Fin}\,5)$.*

1. *For $i \ne j$, the exchange $(i\,j)$ is a swap, moves exactly two strands, and has sign $-1$ (`exchange_isSwap`, `exchange_support_two`, `exchange_sign`). Any permutation that moves exactly two strands is a swap (`involution_support_two_isSwap`).*
2. *The double exchange $(01)(23)$ moves four strands and has sign $+1$ (`two_pair_exchange_support_four`, `two_pair_exchange_even`).*
3. *On the $S_5$ class table the sign character is $-1$ on the transposition class and $+1$ on the double-transposition class (`table_sign_separates`), and the two candidate distributions of [the quotient reading](#prop:meson-quotient-genus-reading) sit in those classes (`candidate_classes`).*

*Now let $R$ be a commutative ring, $q \in R$ a unit, and $[2]_q = q + q^{-1}$.*

4. *$q\,([2]_q - 2) = (q-1)^2$ (`q_mul_twoQ_sub_two`), so $[2]_q = 2$ if and only if $(q-1)^2 = 0$ (`twoQ_eq_two_iff`). If $R$ is a domain, $[2]_q = 2$ if and only if $q = 1$ (`twoQ_eq_two_iff_domain`).*
5. *If $p$ and $2$ are units, the genus-1 Habiro norm $[2]_q\,(2p)^{-1}$ equals $p^{-1}$ if and only if $[2]_q = 2$ (`uniform_scale_eq_inv_p_iff`).*

So in a domain where $p$ and $2$ are units, the torus restriction of the Habiro norm equals $p^{-1}$ only at $q = 1$. At any other unit $q$ the two candidate scales of `MesonEmScaleReading` differ. This compares the two candidates and does not choose between them.

> **Scope.** Items 1 to 3 are facts about permutations. They do not build an instance of `MesonSwapIsTransposition`. That needs two further hypotheses: that strand relabellings act as Bring's symmetries, and that the meson exchange moves exactly one pair of strands. `MesonEmScaleReading` also has no instance. The module's argument that uniformity with the α_EM loop favours the aether-$q$ scale over $p^{-1}$ is a structural argument, not a theorem. The period symbol $p$ is an abstract unit, the measure $(p\,b_1)^{-1}$ is the Betti-route choice, and nothing is compared with data.
