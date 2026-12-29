*Part 1.* By definition, $\langle \delta_1 * \mu, f \rangle = \langle \delta_1 \boxtimes \mu, f(F(X, Y)) \rangle$. This pairs $\mu$ with the series in $Y$ formed by the coefficients of $X^1$ in $f(F(X, Y))$. By the binomial theorem,
$$
  F(X, Y)^k = \bigl(Y + X(1 + Y)\bigr)^k = Y^k + k\,X(1 + Y)Y^{k-1} + X^2(\cdots).
$$
So the coefficient of $X^1$ in $f(F(X, Y)) = \sum_k f_k F^k$ is $\sum_k k f_k (1 + Y) Y^{k-1} = (1 + Y) f'(Y)$.

*Part 2.* The derivative of $\log(1 + t)$ is $(1 + t)^{-1}$, so $(1 + t)\log(1 + t)' = 1$. By part 1, $\langle \delta_1 * \mu, \log(1 + t) \rangle = \langle \mu, 1 \rangle = \mu_0$.
