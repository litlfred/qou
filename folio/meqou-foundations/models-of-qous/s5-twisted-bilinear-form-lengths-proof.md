*Item 1.* For any $i \neq j$, put $r_{ij} = e_i - e_j$ and let $s = (i\,j) \in S_5$. Under the sign-twisted action, $s \cdot r_{ij} = r_{ij}$ and $s \cdot y = (y_i - y_j)\,r_{ij} - y$ for every $y \in R^5$. Invariance $B(r_{ij}, y) = B(r_{ij}, s \cdot y)$ therefore gives
$$
  2B(r_{ij}, y) \;=\; (y_i - y_j)\,B(r_{ij}, r_{ij}).
$$
For $i \in \{0, 1, 2\}$, the transposition $(3\,i)$ maps $r = r_{34}$ to $r_{4i}$, so $B(r_{4i}, r_{4i}) = B(r, r)$. Since $\sum_i x_i = 0$, we have $x = x_3\,r_{34} - \sum_{i < 3} x_i\,r_{4i}$. Pairing with $y$ gives
$$
  2B(x, y) \;=\; \Bigl(x_3(y_3 - y_4) + \sum_{i < 3} x_i(y_i - y_4)\Bigr)\,B(r, r) \;=\; \Bigl(\sum_{i=0}^4 x_i y_i\Bigr)\,B(r, r),
$$
because $-(x_0 + x_1 + x_2 + x_3)y_4 = x_4 y_4$.

*Item 2.* Direct evaluation gives $\sum_i T_i^2 = 9 + 9 = 18$, $\sum_i Y_i^2 = 3 \cdot 4 + 2 \cdot 9 = 30$, and $\sum_i T_i Y_i = 9 - 9 = 0$.

*Item 3.* From $5 \cdot 18 = 90 = 3 \cdot 30$ and regularity of $2$, we get $5B(T, T) = 3B(Y, Y)$ and $B(T, Y) = 0$. Multiplying $g^2 B(T, T) = g'^2 B(Y, Y)$ by $5$ yields $3 g^2 B(Y, Y) = 5 g'^2 B(Y, Y)$; cancelling the regular element $B(Y, Y)$ gives $3g^2 = 5g'^2$, and adding $3g'^2$ yields $8g'^2 = 3(g^2 + g'^2)$.

*Item 4.* Relabelling coordinates permutes the summands of $\sum_i x_i y_i$, while $\operatorname{sgn}(g)^2 = 1$ cancels the twist; the values on $(T, T)$ and $(Y, Y)$ are computed in item 2.

*Item 5.* With weights $w$ on $A$ and $v$ on $B$, the two squared norms are $18v$ and $12w + 18v$. The relation $5(18v) = 3(12w + 18v)$ simplifies to $36(w - v) = 0$, which is equivalent to $w = v$ when $36$ is regular.

*Item 6.* If $(3\,4) \cdot y = y$, then $2y = (y_3 - y_4)\,r$, so $2y_i = 0$ for $i \in \{0, 1, 2\}$; regularity of $2$ forces $y_0 = y_1 = y_2 = 0$, and reading coordinate $3$ gives $y_4 = -y_3$, i.e. $y = y_3\,r$. If $y$ is zero-sum and fixed by the even permutations $(0\,1)(1\,2)$ and $(0\,1)(3\,4)$, then $y_0 = y_1 = y_2$ and $y_3 = y_4$; the zero-sum equation $3y_0 + 2y_3 = 0$ then gives $3y = (-2y_3, -2y_3, -2y_3, 3y_3, 3y_3) = y_3\,Y$. $\square$
