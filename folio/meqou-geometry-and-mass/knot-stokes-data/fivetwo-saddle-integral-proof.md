The three integrals run over the same interval, so the sum can be taken under the integral sign, and there the roots enter only through a polynomial with integer coefficients.

*One polynomial.* For $s$ in $[0,1]$ no factor $1 - y_j s$ is zero, as the next step shows, and the real part of $\log(1 - y_j s)$ is $\log|1 - y_j s|$, so the real parts add up to the logarithm of $\bigl|\prod_j (1 - y_j s)\bigr|$. The roots satisfy $y_1 + y_2 + y_3 = 2$, $y_1y_2 + y_1y_3 + y_2y_3 = 3$ and $y_1y_2y_3 = 1$, hence
$$
\prod_{j=1}^{3} (1 - y_j s) = 1 - 2s + 3s^2 - s^3 .
$$

*It is positive.* The product equals $1 - s(1-s)(2-s)$. The bounds $s(1-s) \le \tfrac14$ and $2 - s \le 2$ hold on $[0,1]$, so the product is at least $\tfrac12$. The absolute value can be dropped, and no logarithm of zero occurs: for every $s$ in $[0,1]$
$$
\sum_{j=1}^{3} \mathrm{Re}\,\log(1 - y_j s) = \log\bigl(1 - 2s + 3s^2 - s^3\bigr) .
$$

*Integrate.* Taking the real part commutes with the integral, and by assumption each of the three integrals converges, so their sum is the integral of the sum. Dividing the last identity by $s$ and integrating over $[0,1]$ gives the statement. $\square$
