*Item 1.* Unfolding $[n]_q! = [n-1]_q!\,[n]_q$ gives both factorisations by commutativity (`qFactU_four_eq_two_mul_3x4`). In $\mathbb Q$ at $q = 2$, the telescoping identity $(q - q^{-1})[n]_q = q^n - q^{-n}$ gives $[n]_2 = \tfrac{2}{3}(2^n - 2^{-n})$ (`qBalU_two_rat`). Substituting this for $n = 2, 3, 4$ shows that the two sides differ (`stiefel_h4_vs_h3_ne_3x4_at_two`).

*Item 2, classification.* If $l_3 \ge 3$ then $l_2 \ge 3$ and $l_1 \ge 3$, so the product is at least $6 \cdot 5 \cdot 4 = 120 > 72$. So $l_3 \in \{0, 1, 2\}$. For each value the product $(l_1 + 3)(l_2 + 2)$ is $72$, $36$ or $24$, which bounds $l_2$ by $6$, $4$ or $3$. A finite check leaves the eight triples. The converse direction is a direct evaluation (`schur3_v4_over_v3_classical_twelve_iff`).

*Item 2, non-identity.* Suppose the equation held for every commutative ring and every unit. In $\mathbb Z$ at $q = 1$ every $[n]_q$ equals $n$, so $(l_1 + 3)(l_2 + 2)(l_3 + 1) = 2 \cdot 9 \cdot 4 = 72$. By the classification the triple is one of the eight. For each of them, the closed form $[n]_2 = \tfrac{2}{3}(2^n - 2^{-n})$ in $\mathbb Q$ shows that the equation fails at $q = 2$ (`no_schur3_v4_over_v3_eq_3x4`).

*Item 3.* By [the twelve-dimensional channel proposition](#prop:meson-twelve-dim-channels), item 1, the triple is one of five. Their degrees are $k_{\min}(2,2,0) = 5$, $k_{\min}(2,0,2) = 3$, $k_{\min}(4,1,0) = 5$, $k_{\min}(4,0,1) = 4$ and $k_{\min}(12,0,0) = 11$ (`unique_min_degree_twelve_channel`).

*Item 4.* The first equality is ring arithmetic. For the second, expand $q\,(1 - q^{-1})^2$ and use $q q^{-1} = 1$. For the third, use $[2]_q = q + q^{-1}$ (`reeb_sub_planck_uv_eq_habiro_norm`). $\square$
