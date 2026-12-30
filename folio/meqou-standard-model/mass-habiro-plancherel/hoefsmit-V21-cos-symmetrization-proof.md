The three items are direct $2 \times 2$ computations; the only point needing care is that $b$ enters only through $b^2$.

*Item 1 for $\sigma_0$.* A diagonal matrix satisfies the quadratic entrywise, and each diagonal entry $x \in \{q, -q^{-1}\}$ is a root of $x^2 - (q - q^{-1})x - 1 = (x - q)(x + q^{-1})$.

*Item 2.* The trace is $d_1 + d_2 = (q^3 - q^{-1})/(q^2 + 1) = q^{-1}(q^4 - 1)/(q^2 + 1) = q^{-1}(q^2 - 1) = q - q^{-1}$, since $q^2 + 1$ is a unit. The determinant is $d_1 d_2 - b^2 = d_1 d_2 - (d_1 d_2 + 1) = -1$.

*Item 1 for $\sigma_1$.* By Cayley–Hamilton every $2 \times 2$ matrix satisfies $M^2 = (\operatorname{tr} M)\,M - (\det M)\,I$. With the trace and determinant of item 2 this is exactly $M^2 = (q - q^{-1})M + I$.

*Item 3.* Since $2$ is a unit, $\cos_{\mathrm{alg}}$ is defined, and $\cos_{\mathrm{alg}}(\zeta^{-1}) = (\zeta^{-1} + \zeta)/2 = \cos_{\mathrm{alg}}(\zeta)$, so multiplying by $t$ gives the same value for $\zeta$ and $\zeta^{-1}$. $\square$
