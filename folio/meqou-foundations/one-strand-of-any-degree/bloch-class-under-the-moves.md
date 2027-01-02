*Let $F$ be a nontrivial commutative ring. Before and after each move, let the values of all regions be units, and at every crossing the four differences and the element $x$ of [the region equations](#thm:region-equations-of-a-link-diagram). Take the class of a diagram as in [the theorem on three links](#thm:links-from-braid-words).*

1. *(quarter turn) Read a diagram after a quarter turn of the picture. The regions $(b, r, t, l)$ of a crossing become $(l, b, r, t)$, and its sign changes. Then the class of the diagram stays the same.*
2. *(first move) A curl has one crossing, with the same region $b$ below and above, the region $l$ on its left and the new region on its right. If the new region has the value $2w_b - w_l$, the class of the crossing is $0$.*
3. *(second move) Let two crossings of opposite signs lie one above the other, and let the regions below and above the pair have equal values. Then the class of the two crossings is $0$.*
4. *(third move) Let $L$ and $G$ be the values of the regions on the left and on the right of three strands, $B_1, B_2$ those of the regions below, and $T_1, T_2$ those above, each from left to right. Let $X$ be the value of the triangle of the word $\sigma_0\sigma_1\sigma_0$, and $Y$ that of the triangle of the word $\sigma_1\sigma_0\sigma_1$. Suppose that*
$$
\begin{aligned}
  G\,(L - X)^2 &= B_1 L T_2 - B_1 T_1 X + B_2 L T_1 - 2 B_2 L T_2 + B_2 T_2 X, \\
  Y\,(L - X)^2 &= B_1 L T_1 - 2 B_1 T_1 X + B_1 T_2 X - B_2 L T_2 + B_2 T_1 X .
\end{aligned}
$$
   *Then the class of the three crossings is the same for both words.*

By item 1 the moves keep the class in every position, not only in the one that is described.

The third move follows for all signs, and this is in Lean too. If all three signs change, the class changes its sign and the region equations stay the same. If the values of the six outer regions are rotated by two places, item 1 at single crossings turns three crossings of sign $+1$ into crossings of the signs $+, -, -$ before the move and $-, -, +$ after it, in the order of the words. Rotation by four places gives $-, -, +$ before and $+, -, -$ after. In both cases the two equations of item 4 are replaced by the rotated ones. With the change of all signs these are the six sign patterns of a third move.

The first equation in item 4 is the region equation of the old triangle, and the second gives the new one its value. With these values the region equations hold after the move if they hold before it. These equalities are exact: no factor $2$ is lost, and no number such as $2$, $3$ or $6$ has to be a unit. Over the complex numbers it is known that the three moves keep the volume and the Chern-Simons value \cite{cho-murakami2015}.
