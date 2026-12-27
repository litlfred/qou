The idea is that a swap of two strands moves a charge vector, up to an overall sign, only along the difference of those two strands. An invariant form can therefore see a difference only through the gap between two charges. The symmetry makes all differences equally long, and this leaves one free number.

*Item 1.* Let $r_{ij} = e_i - e_j$ and let $s$ be the swap of $i$ and $j$. Exchanging the two entries turns $r_{ij}$ into its negative, and the sign of $s$ turns it back, so $s \cdot r_{ij} = r_{ij}$. For any charge vector $y$ the same action gives $s \cdot y = (y_i - y_j)\,r_{ij} - y$. Invariance says $B(r_{ij}, y) = B(r_{ij}, s \cdot y)$, hence
$$
  2B(r_{ij}, y) = (y_i - y_j)\,B(r_{ij}, r_{ij}).
$$
All these lengths are equal. For a colour strand $i$, the swap of $3$ and $i$ takes $r = r_{34}$ to $r_{4i}$, so $B(r_{4i}, r_{4i}) = B(r, r)$. The entries of a charge vector $x$ add up to zero, so $x = x_3\,r_{34} - \sum_{i < 3} x_i\,r_{4i}$. Pairing this with $y$ gives
$$
  2B(x, y) = \Bigl(x_3 (y_3 - y_4) + \sum_{i<3} x_i (y_i - y_4)\Bigr) B(r, r) = \Bigl(\sum_i x_i y_i\Bigr) B(r, r),
$$
because the terms with $y_4$ add up to $-(x_0 + x_1 + x_2 + x_3)\,y_4 = x_4 y_4$.

*Item 2.* The sums of products are $9 + 9 = 18$ for $T$ with itself, $3 \cdot 4 + 2 \cdot 9 = 30$ for $Y$ with itself, and $9 - 9 = 0$ for $T$ with $Y$.

*Item 3.* Five times $18$ is three times $30$, and the factor $2$ can be cancelled. If $g^2 B(T,T) = g'^2 B(Y,Y)$, multiply by $5$ and use the ratio: $3g^2 B(Y,Y) = 5g'^2 B(Y,Y)$. Cancelling $B(Y,Y)$ gives $5g'^2 = 3g^2$, and adding $3g'^2$ gives the claim.

*Item 4.* Relabelling the coordinates permutes the terms of the sum, and the sign enters twice. This holds for every swap, and the swaps generate $S_5$. The values are those of item 2.

*Item 5.* With the weights the two lengths are $18v$ and $12w + 18v$. The condition $90v = 36w + 54v$ is $36(w - v) = 0$, and $36$ can be cancelled.

*Item 6.* If $y$ is fixed by the swap of $3$ and $4$, the formula for $s \cdot y$ reads $2y = (y_3 - y_4)\,r$. So twice each colour entry is zero, and since $2$ is not a zero divisor the colour entries vanish. The entries add up to zero, which leaves $y_4 = -y_3$. For the second statement, $(0\,1)(1\,2)$ is even and rotates the three colour strands, so the three colour entries are equal. The double swap $(0\,1)(3\,4)$ is even too, so the two isospin entries are equal. Then $3y_0 + 2y_3 = 0$, and $3y = (-2y_3, -2y_3, -2y_3, 3y_3, 3y_3) = y_3\,Y$. $\square$
