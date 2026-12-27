The idea is that a swap of two strands moves a charge vector only along the difference of those two strands. An invariant form can therefore see a difference only through the gap between two charges, and the symmetry makes all differences equally long.

*Item 1.* Let $r_{ij} = e_i - e_j$ and let $s$ be the swap of $i$ and $j$. Exchanging the two entries turns $r_{ij}$ into its negative, and the sign of $s$ turns it back, so $s \cdot r_{ij} = r_{ij}$. For any charge vector $v$ the same action gives $s \cdot v = (v_i - v_j)\,r_{ij} - v$. Invariance says $B(r_{ij}, v) = B(r_{ij}, s \cdot v)$, hence
$$
  2B(r_{ij}, v) = (v_i - v_j)\,B(r_{ij}, r_{ij}).
$$
All these lengths are equal: the swap of $4$ and a colour strand $i$ takes $r_{43}$ to $r_{3i}$, and the swap of $3$ and $i$ takes $r_{34}$ to $r_{4i}$. Call the common length $a = B(r, r)$. Now $T = 3\,r_{34}$, whose entries $3$ and $4$ differ by $6$, so $2B(T, T) = 3 \cdot 6\,a = 18a$. Those entries of $Y$ are equal, so $2B(T, Y) = 0$. Finally $Y$ is the sum of the six differences from a colour strand to an isospin strand, and across each of them the entries of $Y$ differ by $5$. So $2B(Y, Y) = 6 \cdot 5\,a = 30a$.

*Item 2.* Five times $18$ is three times $30$, and the factor $2$ can be cancelled. If $g^2 B(T,T) = g'^2 B(Y,Y)$, multiply by $5$ and use the ratio: $3g^2 B(Y,Y) = 5g'^2 B(Y,Y)$. Cancelling $B(Y,Y)$ gives $5g'^2 = 3g^2$, and adding $3g'^2$ gives the claim.

*Item 3.* Relabelling the coordinates permutes the terms of the sum, and the sign enters twice. The values are $9 + 9$ and $3 \cdot 4 + 2 \cdot 9$.

*Item 4.* With the weights the two lengths are $18v$ and $12w + 18v$. The condition $90v = 36w + 54v$ is $36(w - v) = 0$.

*Item 5.* If $v$ is fixed by the swap of $3$ and $4$, the formula above reads $2v = (v_3 - v_4)\,r$. So the colour entries vanish and $v_4 = -v_3$. For the second statement, the rotation makes the three colour entries equal, and the double swap makes the two isospin entries equal. Then $3y_0 + 2y_3 = 0$, so $3y = (-2y_3, -2y_3, -2y_3, 3y_3, 3y_3)$. $\square$
