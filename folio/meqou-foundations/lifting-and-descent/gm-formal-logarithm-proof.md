*Part 1.* Both sides of $\log(fg) = \log f + \log g$ have constant term $0$, so it suffices to compare derivatives. Since $\int$ is a right inverse of $d/dt$, the derivative of $\log f$ is $f'f^{-1}$, and $(fg)'(fg)^{-1} = f'f^{-1} + g'g^{-1}$ by the product rule. Then $\log 1 = 0$ because $1' = 0$, and $\log(f^n) = n\log f$ follows by induction.

*Part 2.* The derivative of $\log(1 + t)$ is $(1 + t)^{-1} = \sum_{k \ge 0} (-1)^k t^k$. Integrating term by term gives the series.

*Part 3.* Pair both sides with distributions on two variables. The coefficient of $X^aY^b$ in $L(X + Y + XY)$ is $\langle \delta_a * \delta_b, L \rangle$, where $\delta_a$ is the distribution $\langle \delta_a, f \rangle = \operatorname{coeff}_a f$ and $*$ is the convolution of the [distribution algebra](#prop:distribution-algebra) of $\widehat{\mathbb{G}}_m$. So it suffices to show
$$
  \langle \delta_a * \delta_b, L \rangle = [b = 0]\,L_a + [a = 0]\,L_b ,
$$
where $L_a$ is the $t^a$ coefficient of $L$.

First, for every distribution $\mu$, $\langle \delta_1 * \mu, f \rangle = \langle \mu, (1 + t)f' \rangle$. To see this, note that the coefficient of $X^1Y^n$ in $f(X + Y + XY)$ is the $t^n$ coefficient of $(1 + t)f'(t)$, because $\partial_X (X + Y + XY)^k$ at $X = 0$ is $k(1 + Y)Y^{k-1}$. Since $(1 + t)L' = 1$, this gives $\langle \delta_1 * \mu, L \rangle = \mu_0$. Expanding $(1 + t)$ times the derivative of $t^a$ gives $\delta_1 * \delta_a = (a + 1)\delta_{a+1} + a\,\delta_a$. Since $a + 1$ is a unit, $\delta_{a+1}$ is a combination of $\delta_1 * \delta_a$ and $\delta_a$.

The displayed identity now follows by induction on $a$. For $a = 0$ it reads $\langle \delta_b, L \rangle = L_b$, since $\delta_0$ is the unit. For the step, express $\delta_{a+1} * \delta_b$ through $\delta_1 * (\delta_a * \delta_b)$ and $\delta_a * \delta_b$, using associativity of convolution. The term $\langle \delta_1 * (\delta_a * \delta_b), L \rangle$ is the constant coefficient of $\delta_a * \delta_b$, which is $[a = b = 0]$. The coefficients $L_{a+1} = (-1)^a/(a+1)$ satisfy the same recursion, so the identity holds for $a + 1$.
