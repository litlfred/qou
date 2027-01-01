Both sides are Laurent polynomials in $q$ with integer coefficients, so it is enough to prove the formula over $\mathbb{Q}(q)$. There $W$ is the sum of a line on which $\sigma_1 = \sigma_2 = q$, and of the two-dimensional representation of $H_3(q)$. Put $h = q - q^{-1}$.

On the line $V = 1$. On the two-dimensional part $\sigma_1$ and $\sigma_2$ are conjugate, so $\det V = 1$. The matrices of $\sigma_1, \sigma_2$ on $W$ give $\operatorname{tr}_W\sigma_1 = q + h$ and $\operatorname{tr}_W(\sigma_1\sigma_2) = qh$. With $\sigma_2^{-1} = \sigma_2 - h$ this gives $\operatorname{tr}_W V = qh - h(q + h) = -h^2$, so the trace of $V$ on the two-dimensional part is $x = -1 - h^2$.

A $2 \times 2$ matrix with determinant $1$ and trace $x$ has a cube of trace $x^3 - 3x$. So
$$
  t = 1 + x^3 - 3x = 1 - (1 + h^2)^3 + 3(1 + h^2) = 3 - h^4(h^2 + 3),
$$
and $h^2 + 3 = q^2 + 1 + q^{-2}$. The computation is the same on both spaces.

If $R$ is ordered and $q > 0$, then $h^4 \ge 0$ and $q^2 + 1 + q^{-2} > 0$, so $t \le 3$. If $1 < q \le \tfrac{23}{20}$, then $0 < h < 1$, because $h < 2(q - 1) \le \tfrac{3}{10}$. So $h^4(h^2 + 3) < 1$ and $t > 2$. $\square$
