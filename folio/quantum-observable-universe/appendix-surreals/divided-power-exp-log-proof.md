**Item (1).** The divided-power axiom $\gamma_n(x + y) = \sum_{i + j = n} \gamma_i(x)\,\gamma_j(y)$ gives $\exp_\gamma((x+y)X) = \exp_\gamma(xX)\,\exp_\gamma(yX)$. Take $x = a$, $y = -a$; then $\exp_\gamma(0) = 1$, because $\gamma_0(0) = 1$ and $\gamma_n(0) = 0$ for $n \ge 1$.

**Item (2).** The axiom $\gamma_n(c\,x) = c^n \gamma_n(x)$ with $c = -1$ gives $\gamma_n(-a) = (-1)^n \gamma_n(a)$. So the coefficient of $X^n$ in $1 - \exp_\gamma(-aX)$ is $0$ for $n = 0$ and $(-1)^{n+1}\gamma_n(a)$ for $n \ge 1$. Multiplying by $q$ and using (1) gives $q\,(1 - q^{-1}) = q - 1$.

**Item (3).** By (2), $(q - 1)^2 = q^2 (1 - q^{-1})^2$. Multiplying by the unit $q^2$ is injective, so $M(1 - q^{-1})^2 = V$ holds exactly when $M (q-1)^2 = V q^2$.

**Item (4).** The axiom $\gamma_1(x)\,\gamma_n(x) = (n+1)\,\gamma_{n+1}(x)$, with $\gamma_1(a) = a$, gives that the coefficient of $X^n$ in $\frac{d}{dX} q$, namely $(n+1)\,\gamma_{n+1}(a)$, equals $a\,\gamma_n(a)$. For the logarithm, the coefficient of $X^n$ in $\frac{d}{dX} L_\gamma(h)$ is $(n+1) \cdot n!\,\gamma_{n+1}(h) = (n+1)!\,\gamma_{n+1}(h) = h^{n+1}$, by the identity $n!\,\gamma_n(x) = x^n$. So $\frac{d}{dX} L_\gamma(h) = \sum_{n \ge 0} h^{n+1} X^n$, and multiplying by $1 - hX$ telescopes to $h$. ∎
