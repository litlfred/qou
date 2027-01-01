Everything is a polynomial identity in $s = q + q^{-1}$, which is why the coefficient is forced.

Since $q^{2} + q^{-2} = s^{2} - 2$, the polynomial is $J_{4_1} = s^{2} - s - 1$. Also $h^{2} = q^2 - 2 + q^{-2} = s^{2} - 4$. Subtracting,
$$
  J_{4_1} - 1 - \tfrac34 h^{2} = s^2 - s - 2 - \tfrac34 (s^2 - 4) = \tfrac14 (s - 2)^{2} .
$$
So the remainder is a square. To write it in terms of $h$, note that $h^{2} = (s-2)(s+2)$ and that the denominator in the statement is $h^{2} + 8 + 4s = s^{2} + 4s + 4 = (s+2)^{2}$, which is positive for $q > 0$. Hence
$$
  \frac{h^{4}}{4\,(h^{2} + 8 + 4s)} = \frac{(s-2)^{2}(s+2)^{2}}{4\,(s+2)^{2}} = \tfrac14 (s-2)^{2},
$$
which is the remainder found above. It vanishes only when $s = 2$, that is $q = 1$. The symmetry under $q \mapsto q^{-1}$ holds because $s$ is symmetric. Near $q = 1$, $s - 2 = h^{2}/(s+2)$ is of order $h^{2}$, so the remainder is of order $h^{4}$.
