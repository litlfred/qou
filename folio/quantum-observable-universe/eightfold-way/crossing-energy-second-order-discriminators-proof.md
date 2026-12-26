Item 1 is a polynomial identity in $(m_0, b, c)$, checked state by state from the values of $(2I, Y)$.

For the ladder, the recursion gives $[k+2]_q - 2[k+1]_q + [k]_q = (d-2)[k+1]_q$ for every $k$ and every $q, q^{-1}$ (`qCheb_unit_second_diff`). If $q q^{-1} = 1$, then $d^2 = h^2 + 4$ and $(d-2)(d+2) = h^2$ (`loopD_and_crossingH_identities`), and applying the recursion twice gives $[k+4]_q - 2[k+2]_q + [k]_q = h^2[k+2]_q$ (`qCheb_two_step_second_diff`).

In items 2 and 3 the first-order part cancels by item 1, so each second difference is $4\kappa$ times a second difference of the ladder, which the two laws above evaluate. The octet combination weights the ladder values at $s = 0, 1, 2$ by $2, -4, 2$, so it is twice the lower decuplet second difference. The cross-multiplied ratios follow by substitution. Item 4 is the same computation on the meson weights, with $[0]_q = 0$ and $[2]_q = d$ (`qCheb_low_rungs`) at $r = 0$.

For item 5, $1 < q$ and $q q^{-1} = 1$ give $0 < q^{-1} < 1$, so $h > 0$, and $q(d - 2) = (q - 1)^2 > 0$ gives $d > 2$. Then the unit-step law gives $[m+2]_q - [m+1]_q = (d-2)[m+1]_q + ([m+1]_q - [m]_q)$, and induction from $[0]_q = 0 < 1 = [1]_q$ gives positivity and monotonicity. A product of a nonzero $\kappa$ with a positive element is nonzero. $\square$
