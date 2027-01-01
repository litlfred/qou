Items 1 and 2 are polynomial identities. Item 3 follows by induction on the recursion, which is symmetric in $q$ and $q^{-1}$; the closed form follows by the same induction, using $q q^{-1} = 1$.

For item 4, multiply the second difference by $q - q^{-1}$ and use the closed form. The left side becomes $q^{k+2a} - q^{-(k+2a)} - 2(q^{k+a} - q^{-(k+a)}) + q^k - q^{-k}$, and the right side $(q^a + q^{-a} - 2)(q^{k+a} - q^{-(k+a)})$. These agree once $q^a q^{-a} = 1$ is used (`rung_second_diff_mul`). For $1 < q$, $q - q^{-1} > 0$, so it cancels. Positivity of the factor follows from $q^a + q^{-a} - 2 = (q^a - 1)^2 q^{-a}$ with $q^a > 1$.

For item 5, the product equals $\kappa^2 (q^a + q^{-a} - 2)\,[a + r]_q\,([a + r]_q - [r]_q)$. Each factor is positive: $\kappa^2 > 0$ since $\kappa \neq 0$, the curvature factor by item 4, and $[a + r]_q > 0$ and $[a + r]_q > [r]_q$ because the ladder is positive and strictly increasing for $1 < q$ (`qCheb_pos_and_strictMono_of_gt_two`).

For item 6, $q + q^{-1} - 2 = d - 2$ and $q^2 + q^{-2} - 2 = (q - q^{-1})^2$ using $q q^{-1} = 1$. If $d - 2 = h^2$, then $(d-2)(d+2) = h^2$ gives $(d - 2)(d + 2) = d - 2$, so $d + 2 = 1$ since $d - 2 > 0$, which contradicts $d > 2$. $\square$
