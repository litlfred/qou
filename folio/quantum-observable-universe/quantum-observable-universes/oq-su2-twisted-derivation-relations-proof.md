Each relation comes from applying $\varphi$ to one defining relation of $A$ and expanding both sides with the twisted Leibniz rule. The rule is easy to evaluate on generators, because $\chi_u$ and $\varepsilon$ vanish on $\beta$ and $\gamma$ and are $u, u^{-1}$ and $1, 1$ on $\alpha, \delta$.

*The unit.* Taking $x = y = 1$ gives $\varphi(1) = \varphi(1) + \varphi(1)$, so $\varphi(1) = 0$.

*The determinant.* Apply $\varphi$ to $\alpha\delta - q\beta\gamma = 1$. The rule gives $\varphi(\alpha\delta) = \varphi(\alpha)u^{-1} + \varphi(\delta)$, and $\varphi(\beta\gamma) = \varphi(\beta)\chi_u(\gamma) + \varepsilon(\beta)\varphi(\gamma) = 0$. With $\varphi(1) = 0$ this reads $u^{-1}\varphi(\alpha) + \varphi(\delta) = 0$.

*The off-diagonal generators.* Apply $\varphi$ to $\alpha\beta = q\beta\alpha$. The left side is $\varphi(\alpha)\chi_u(\beta) + \varepsilon(\alpha)\varphi(\beta) = \varphi(\beta)$. The right side is $q(\varphi(\beta)\chi_u(\alpha) + \varepsilon(\beta)\varphi(\alpha)) = qu\,\varphi(\beta)$. So $(1 - qu)\varphi(\beta) = 0$. The relation $\alpha\gamma = q\gamma\alpha$ gives $(1 - qu)\varphi(\gamma) = 0$ in the same way.

The asymmetry between the two sides of the rule is what makes the twist visible. On the left, $\alpha$ meets the counit and contributes $1$. On the right, it meets $\chi_u$ and contributes $u$. In an integral domain, the relation then forces $qu = 1$ unless $\varphi$ kills $\beta$.
