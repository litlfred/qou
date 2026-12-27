The exponents carry the whole argument: area is a product of the two side lengths and perimeter is a sum, so a mixed second difference kills the perimeter and leaves one unit of area.

*Item 1.* By induction on $X$, $s(X) = u^X$. By induction on $T$, $W(T, X) = (u^X)^T = u^{TX}$ (`wilsonRectAreaExpectation_eq_pow_area`). Joining rectangles adds one side length while the other is fixed, so the exponents add.

*Item 2.* By item 1, both sides are $c^2$ times powers of $v$ and $u$. The exponents of $v$ agree, since $(T + 1 + X + 1) + (T + X) = (T + 1 + X) + (T + X + 1)$. For $u$ one uses $(T + 1)(X + 1) + TX = (T + 1)X + T(X + 1) + 1$, which leaves exactly one extra factor $u$ on the left. With $u = 1$ the two products are equal.

*Item 3.* All four values of $D$ are positive, because each is a product of positive factors. Hence $B = D(T + 1, X)\,D(T, X + 1) > 0$, and item 2 writes the other product as $uB$, with $0 < uB < B$.

*Item 4.* Expanding with $q q^{-1} = 1$ gives $P = q + q^{-1} - 2$, so $(q + q^{-1})(1 - u) = q + q^{-1} - 2 = P$. Here $q - 1 > 0$ and $1 - q^{-1} > 0$, so $P > 0$. As $q + q^{-1} > 0$, both $u$ and $1 - u$ are positive. For the second part, $1 < 1 + aP < 1 + bP$, and the inverse of a larger number above $1$ is a smaller number in $(0, 1)$.
