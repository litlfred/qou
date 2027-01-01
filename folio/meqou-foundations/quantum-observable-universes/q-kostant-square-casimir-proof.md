The theorem already makes $D^2$ block diagonal. The idea is to compare the two blocks. Each contains a quadratic polynomial in $\partial$ and a product of $e$ and $f$, and the polynomials differ by exactly the amount that the third relation supplies.

*The hypotheses of the theorem.* From $EF + FE = 1$ and $E^2 = F^2 = 0$ follow $EFE = E$ and $FEF = F$. So $P = EF$ is a projector with complement $FE$, and $eE$ and $fF$ go between the two spin states in the required directions. The laws for $eE$ and $fF$ are those for $e$ and $f$, because the spin strand commutes with the particle.

*Item 1.* Expand the squares and use $q_2 q_2^{-1} = 1$:

$$
  q_2^{-1}(U - 1) - q_2 (V - 1) = q_2^{-1} ef - q_2\, fe - 8\,\partial + 4 (q_2 - q_2^{-1})\,\partial^2 .
$$

The last two terms are $-4\,\partial\,(1 + k)$. The left side therefore vanishes exactly when the third relation holds.

*Item 2.* The products of the off-diagonal parts are $eE \cdot fF = ef\,EF$ and $fF \cdot eE = fe\,FE$. The theorem then gives $D^2 = U\,EF + V\,FE$. By item 1, $U = 1 + q_2 W$ and $V = 1 + q_2^{-1} W$. Since $EF + FE = 1$, the two ones add up to $1$, and the rest is $W (q_2 EF + q_2^{-1} FE)$.

*Item 3.* The first law gives $k e = q_2^{-2} e k$: moving $\partial$ past $e$ rescales it and adds a constant, and $k$ is the combination in which the constant is absorbed. The same holds for $W$. To see it, write $W$ through $U$ on the left of $e$, and through $V$ on the right of $e$. Both sides of $W e = q_2^{-2} e W$ then contain the product $efe$ with the same coefficient $q_2^{-1}$, and the terms in $\partial$ agree by the first law. In the same way $f k = q_2^{-2} k f$ and $f W = q_2^{-2} W f$. Moreover $W$ and $k$ commute with $\partial$, because $\partial$ commutes with $ef$. As $W$ and $k$ pick up the same factor when they pass $e$ or $f$, the factors cancel in $W k^{-1}$.

*Item 4.* Use $W = q_2 (V - 1)$. The term $fe$ vanishes on $v$, so

$$
  W v = 4\,\partial v + 4 q_2^{-1} \partial^2 v .
$$

The hypothesis on $k$ says $(q_2 - q_2^{-1})\,\partial v = (1 - q_2^{-a})\, v$. Multiplying by $(q_2 - q_2^{-1})^2$ gives

$$
  4 (1 - q_2^{-a}) \bigl( (q_2 - q_2^{-1}) + q_2^{-1}(1 - q_2^{-a}) \bigr) v = 4 (1 - q_2^{-a})(q_2 - q_2^{-(a+1)})\, v ,
$$

and multiplying out the product gives the stated value.
