The square of a sum contains each mixed product twice and also the squares, and the squares are what is lost.

Expanding, $S^2 = \sum_i s_i^2 + 2\sum_{i<j} s_is_j$. In Lean this is an induction on the list: adding a first element $x$ to a list with sum $S'$ adds $x^2$ to the squares and $xS'$ to the mixed products, and $(x + S')^2 = x^2 + 2xS' + S'^2$ (`sq_sum_eq`). Since $m \geq 1$ and every $s_i > 0$, the sum of squares is positive. So $2\sum_{i<j} s_is_j < S^2$. Dividing by $2S^2 > 0$ gives $\alpha < \tfrac12$.
