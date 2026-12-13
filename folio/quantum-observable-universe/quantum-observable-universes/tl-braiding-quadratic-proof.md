Expand both triple products using $e_i^2 = \delta e_i$ and $e_i e_j e_i = e_i$. Terms with at most one $e$, and the terms $e_1e_2$, $e_2e_1$, appear symmetrically and cancel. What remains on the left is $(\alpha^2\beta + \delta\alpha\beta^2 + \beta^3)e_1$ and on the right the same coefficient times $e_2$, which is item 1. In Lean this is a `simp` normalisation followed by `module`.

For item 2, the braid relation says the scalar $\beta(\alpha^2 + \delta\alpha\beta + \beta^2)$ kills $e_1 - e_2$. Under the no-torsion hypothesis that scalar is $0$, and since $\beta$ is a unit, $\alpha^2 + \delta\alpha\beta + \beta^2 = 0$; dividing by $\beta^2$ gives the quadratic in $u$. The converse substitutes the quadratic into item 1. In the standard representation $e_1 - e_2$ has an entry equal to $1$, so a scalar killing it is zero.

For item 3, $(u + e)(u^{-1} + e) = 1 + (u + u^{-1} + \delta)e$, and $u + u^{-1} = -\delta$ because $u$ is a root. Then $\sigma - \sigma^{-1} = u - u^{-1}$, and $(u - u^{-1})^2 = (u + u^{-1})^2 - 4 = \delta^2 - 4$.

Item 4: $\sigma = \sigma^{-1}$ means $u - u^{-1} = 0$, so $\delta^2 - 4 = 0$. Conversely, if $\delta^2 = 4$ then $(u - u^{-1})^2 = 0$, and in a reduced ring a square-zero element is zero.

Item 5 is $(q + q^{-1})^2 - 4 = (q - q^{-1})^2$, positive because $q \neq q^{-1}$ for $q > 1$.
