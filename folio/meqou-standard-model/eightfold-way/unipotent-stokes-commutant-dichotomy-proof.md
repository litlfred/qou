*Item 1.* The determinant of a companion of $X^3 + a_2X^2 + a_1X + a_0$ is $-a_0$, and for $(X - 1)(X^2 - dX + 1)$ the constant term is $-1$, so the determinant is $1$. Since $1$ is a root, the vector $(1, 1, 1)$ is sent to $(1, 1, -a_0 - a_1 - a_2) = (1, 1, 1)$.

*Item 2.* $U$ is upper triangular with ones on the diagonal, so its determinant is $1$; multiplying out $U(\alpha, \beta, \gamma)\,U(-\alpha, -\beta, \alpha\beta - \gamma)$ gives the identity, the corner entry being $(\alpha\beta - \gamma) - \alpha\beta + \gamma = 0$.

*Item 3.* A scalar matrix commutes with everything. For $D = \mathrm{diag}(q^{-r}, 1, q^{r})$ the off-diagonal entries of $UD - DU$ are $\alpha(1 - q^{-r})$, $\beta(q^{r} - 1)$ and $\gamma(q^{r} - q^{-r})$. Since $q > 1$ and $r \ge 1$ give $q^{-r} < 1 < q^{r}$, all three factors are nonzero, so $UD = DU$ forces $\alpha = \beta = \gamma = 0$; the converse is immediate. $\square$
