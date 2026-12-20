All three facts come from two simple shapes: the matrix is triangular, and the continuant is a second-order linear recurrence whose closed form can be guessed and checked.

*Item 1.* Every entry of $V$ below the diagonal is $0$, so $V$ is upper triangular and its determinant is the product of the diagonal entries, $(-1)^{2g} = 1$. The same argument gives $\det V = (-1)^m$ for the $m \times m$ matrix of this shape and every $m$; the knot case is $m = 2g$ even.

*Item 2.* The identity $(X + 1)\,D_m = X^{m+1} + (-1)^m$ holds for every $m$, by strong induction. For $m = 0$ both sides are $X + 1$, and for $m = 1$ both are $X^2 - 1$. For $m + 2$, multiply the recurrence by $X + 1$ and substitute the two earlier cases:

$$
  (X + 1)\,D_{m+2} = (X - 1)\bigl(X^{m+2} + (-1)^{m+1}\bigr) + X\bigl(X^{m+1} + (-1)^m\bigr) = X^{m+3} + (-1)^{m+2},
$$

where the terms $\pm X^{m+2}$ cancel, the terms $(-1)^{m+1}X$ and $(-1)^m X$ cancel, and the constant left over is $-(-1)^{m+1} = (-1)^{m+2}$. Setting $m = 2g$ makes $(-1)^m = 1$, which gives $(X + 1)\,D_{2g} = X^{n} + 1$.

*Item 3.* $X^{2n} - 1 = (X^n + 1)(X^n - 1)$, and by item 2 the first factor is $D_{2g}\,(X + 1)$. So $X^{2n} - 1 = D_{2g}\cdot (X + 1)(X^n - 1)$. $\square$

The continuant is the expansion of $\det(V - X V^{\mathsf T})$ along its last row, which would make $D_{2g}$ the Alexander polynomial of $T(2, n)$ and item 3 the statement that its monodromy has order dividing $2n$; that expansion is not part of this proposition.
