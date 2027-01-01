*Item 1.* Induction on $X$ gives $s(X) = u^X$, and induction on $T$ gives $W(T, X) = (u^X)^T = u^{T X}$. Additivity $(T + T')X = T X + T' X$ and $T(X + X') = T X + T X'$ then yields both side-concatenation identities.

*Item 2.* Substituting $W(T, X) = u^{T X}$ into $D(T, X) = c\,v^{2(T + X)}\,W(T, X)$ matches the $c^2$ and $v^{2(2T + 2X + 2)}$ factors on both sides because $(T + 1 + X + 1) + (T + X) = (T + 1 + X) + (T + X + 1)$, while $(T + 1)(X + 1) + T X = (T + 1)X + T(X + 1) + 1$ leaves one factor of $u$ on the left; setting $u = 1$ equates the two products.

*Item 3.* When $0 < u < 1$, $v > 0$, and $c > 0$, every factor $D(T', X') = c\,v^{2(T' + X')} u^{T' X'}$ is strictly positive, so $B = D(T + 1, X)\,D(T, X + 1) > 0$ and $0 < u B < 1 \cdot B = B$.

*Item 4.* Using $q\,q^{-1} = 1$, $P = (q - 1)(1 - q^{-1}) = q + q^{-1} - 2$. Since $q > 1$ gives $q - 1 > 0$ and $1 - q^{-1} = q^{-1}(q - 1) > 0$, one has $P > 0$ and $q + q^{-1} = P + 2 > 0$. From $(q + q^{-1})u = 2$, $(q + q^{-1})(1 - u) = q + q^{-1} - 2 = P > 0$, forcing $u > 0$ and $1 - u > 0$, hence $0 < u < 1$. Similarly, $0 < a < b$ and $P > 0$ give $1 < 1 + a P < 1 + b P$; multiplying by the positive inverses $u_a, u_b$ yields $0 < u_b < u_a < 1$. $\square$
