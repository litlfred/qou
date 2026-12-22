*Let $y_1, y_2, y_3$ be the roots of $X^3 - 2X^2 + 3X - 1$, and let*

$$
\mathrm{Li}_2^{\mathrm{ext}}(y) = -\int_0^1 \log(1 - ys)\,\frac{ds}{s}
$$

*with the principal logarithm, assuming that this integral converges absolutely at each root. Then*

$$
\sum_{j=1}^{3} \mathrm{Re}\,\mathrm{Li}_2^{\mathrm{ext}}(y_j)
= -\int_0^1 \log\bigl(1 - 2s + 3s^2 - s^3\bigr)\,\frac{ds}{s} .
$$

The assumption holds at these roots: each has real part below $1$, so $1 - y_j s$ has positive real part on $[0,1]$, and the integrand is bounded near $s = 0$.

Two of the three roots lie outside the unit disc, where the series $\sum_k y^k/k^2$ diverges. The integral on the right has no such difficulty: it is an ordinary integral of the logarithm of a positive polynomial. The [saddle sum rule](#prop:fivetwo-saddle-sum-rule) gives its value. With $t$ the real root and $a$ the root in the upper half-plane,

$$
\int_0^1 \log\bigl(1 - 2s + 3s^2 - s^3\bigr)\,\frac{ds}{s}
= \frac{\pi^2}{6} + \frac{(\log t)^2}{2} - \frac23\bigl(\arg a - \pi\bigr)^2 .
$$
