Both bounds become visible once the differences are written in powers of $h$, because every coefficient is then positive.

*Item 1.* Multiplying out, $\chi_5^2 = q^{10} - 2 + q^{-10}$ and $\chi_3\chi_7 = q^{10} - q^4 - q^{-4} + q^{-10}$. The difference is $q^4 - 2 + q^{-4} = (q^2 - q^{-2})^2$. For the second identity put $y = h^2$. Then $q^2 + q^{-2} = y + 2$, so $(q^2 - q^{-2})^2 = y^2 + 4y$, and $\chi_5 = h\,(y^2 + 5y + 5)$. Hence

$$
  25\,\chi_3\chi_7 - 21\,\chi_5^2 = 4\,\chi_5^2 - 25\,(q^2 - q^{-2})^2 = 4y\,(y^2 + 5y + 5)^2 - 25\,(y^2 + 4y) = y^2\,(4y^3 + 40y^2 + 140y + 175).
$$

Both identities are `h2_lepton_bend_strip_and_chebyshev_exact`.

*Item 2.* For $q > 1$ we have $h > 0$ and $q^2 > q^{-2}$, so both right-hand sides in item 1 are positive. For the ordering, $\chi_{n+2} - \chi_n = q^n(q^2 - 1) + q^{-n-2}(q^2 - 1) > 0$, and $\chi_3 = (q - q^{-1})(q^2 + 1 + q^{-2}) > 0$.

*Item 3.* In $x(w)\,x(w + 4) - x(w + 2)^2$ the terms with $c^2$ and $d^2$ cancel. The mixed terms give $cd\,g^wu^w(g^4 + u^4 - 2g^2u^2) = cd\,g^wu^w(g^2 - u^2)^2 \geq 0$ (`two_mode_log_convexity_commring_exclusion`).
