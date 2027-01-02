*Item 1.* By additivity $\gamma_n(x + y) = \sum_{i+j=n}\gamma_i(x)\gamma_j(y)$, $\exp_\gamma((x + y)X) = \exp_\gamma(xX)\exp_\gamma(yX)$. Setting $x = a$, $y = -a$ yields $\exp_\gamma(aX)\exp_\gamma(-aX) = \exp_\gamma(0) = 1$.

*Item 2.* Scaling $\gamma_n(-a) = (-1)^n \gamma_n(a)$ gives the coefficient $(-1)^{n+1}\gamma_n(a)$ for $n \ge 1$ and $0$ for $n = 0$ in $1 - \exp_\gamma(-aX)$. Multiplying by $q$ and using item 1 gives $q(1 - q^{-1}) = q - 1$.

*Item 3.* Squaring item 2 yields $(q - 1)^2 = q^2 (1 - q^{-1})^2$. Because $q^2$ is a unit in $A[[X]]$, multiplication by $q^2$ is injective, proving the equivalence.

*Item 4.* From $\gamma_1(a)\gamma_n(a) = (n + 1)\gamma_{n+1}(a)$ and $\gamma_1(a) = a$, the $X^n$-coefficient of $q'$ is $(n + 1)\gamma_{n+1}(a) = a\,\gamma_n(a)$, so $q' = aq$. Similarly, the $X^n$-coefficient of $L_\gamma(h)'$ is $(n + 1)!\,\gamma_{n+1}(h) = h^{n+1}$, giving $(1 - hX) L_\gamma(h)' = h$. $\square$
