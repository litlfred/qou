The three integrals run over the same interval, so the sum can be taken under the integral sign, and there the roots enter only through a polynomial with integer coefficients.

*One polynomial.* For $s$ in $[0,1]$ no factor $1 - y_j s$ is zero, as the next step shows, and the real part of $\log(1 - y_j s)$ is $\log|1 - y_j s|$, so the real parts add up to the logarithm of $\bigl|\prod_j (1 - y_j s)\bigr|$. The roots satisfy $y_1 + y_2 + y_3 = 2$, $y_1y_2 + y_1y_3 + y_2y_3 = 3$ and $y_1y_2y_3 = 1$, hence
$$
\prod_{j=1}^{3} (1 - y_j s) = 1 - 2s + 3s^2 - s^3 .
$$

*It is positive.* The product equals $1 - s(1-s)(2-s)$. The bounds $s(1-s) \le \tfrac14$ and $2 - s \le 2$ hold on $[0,1]$, so the product is at least $\tfrac12$. The absolute value can be dropped, and no logarithm of zero occurs: for every $s$ in $[0,1]$
$$
\sum_{j=1}^{3} \mathrm{Re}\,\log(1 - y_j s) = \log\bigl(1 - 2s + 3s^2 - s^3\bigr) .
$$

*Integrate.* Taking the real part commutes with the integral, and by assumption each of the three integrals converges, so their sum is the integral of the sum. Dividing the last identity by $s$ and integrating over $[0,1]$ gives the statement.

*The roots.* The cubic has a real root $t$ in $(0,1)$, because it is $-1$ at $0$ and $1$ at $1$. The other two roots add up to $2 - t$ and have the product $1/t$. The quadratic with this sum and product has the discriminant $(2-t)^2 - 4/t$, which is negative because $t(2-t)^2 < 4$. So these roots are conjugate, $a$ and $\bar a$, with real part $(2-t)/2 < 1$ and $|a|^2 = 1/t > 1$. At a root $y$ the integrand is continuous on $(0,1]$, because $1 - ys$ is not a negative real number or $0$, and it is bounded near $0$, so the integral converges absolutely. The same holds for the real integral: the cubic $1 - 2s + 3s^2 - s^3$ is positive on $[0,1]$, and its logarithm divided by $s$ tends to $-2$ at $0$. For $|y| > 1$ the terms $y^k/k^2$ do not tend to zero, so the series $\sum_k y^k/k^2$ diverges at $a$ and $\bar a$.

*The value.* The [saddle sum rule](#prop:fivetwo-saddle-sum-rule) says that $\sum_j \mathrm{Li}_2^{\mathrm{ext}}(y_j) = -\frac{\pi^2}{6} - \frac{(\log t)^2}{2} + \frac23(\arg a - \pi)^2$. This number is real, so it is the sum of the real parts, which is the integral with the sign changed. $\square$
