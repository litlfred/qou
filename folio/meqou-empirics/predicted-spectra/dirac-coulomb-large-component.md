*Let $R$ be a commutative ring, $A$ an $R$-algebra, $M, \varepsilon, u \in R$ and $V, T, \phi, \chi, K' \in A$. Suppose that*
$$
  (V + M)\,\phi + T\chi = (M + \varepsilon)\,\phi, \qquad T\phi + (V - M)\,\chi = (M + \varepsilon)\,\chi,
$$
*that $K'$ is a two-sided inverse of $K = (2M + \varepsilon) - V$, and that $u\,(2M) = 1$. Then:*

1. ***Elimination.*** *$\chi = K'T\phi$ and $(\varepsilon - V)\,\phi = T K' T \phi$.*
2. ***Expansion.*** *$T K' T = u\,T^2 - u^2\,T(\varepsilon - V)T + u^2\,T(\varepsilon - V)^2 K' T$.*

The two equations are the Dirac operator with time component, mass and potential written on the large component $\phi$ and the small component $\chi$: the time component acts as $+1$ on $\phi$ and $-1$ on $\chi$, so no matrix is used. Item 2 is exact: the first term is the kinetic term, the second carries every correction of the next order, and the third is the remainder.

**Physical reading (not part of the statement).** With $M = mc^2$ the rest energy, $\varepsilon$ the energy above it, $V$ the potential $A_0$ and $T = c\,\boldsymbol{\sigma}\cdot\mathbf{p}$, the factor $u = 1/(2mc^2)$ gives $u\,T^2 = (\boldsymbol{\sigma}\cdot\mathbf{p})^2/(2m)$ and $u^2\,T(\varepsilon - V)T = (\boldsymbol{\sigma}\cdot\mathbf{p})(\varepsilon - V)(\boldsymbol{\sigma}\cdot\mathbf{p})/(4m^2c^2)$, while the remainder carries a further factor $1/c^2$. This is the starting point of the expansion of Foldy and Wouthuysen \cite{foldy-wouthuysen1950}.

**Proof.** *Elimination.* The second equation says $T\phi = \bigl((M + \varepsilon) - V + M\bigr)\chi = K\chi$. Multiplying on the left by $K'$, which inverts $K$ from the left, gives $\chi = K'T\phi$. The first equation says $(\varepsilon - V)\,\phi = (M + \varepsilon)\phi - (V + M)\phi = T\chi$, and substituting $\chi$ gives $(\varepsilon - V)\phi = TK'T\phi$.

*Expansion.* Write $W = \varepsilon - V$, so that $K = 2M + W$. From $KK' = 1$, $(2M)K' = 1 - WK'$, and multiplying by $u$ gives $K' = u - uWK'$. Using this identity a second time, for the $K'$ on its right, gives $K' = u - u^2W + u^2W^2K'$. Multiplying by $T$ on both sides gives item 2. Nothing is dropped: each step is an equality, and the higher order is the explicit last term. $\square$
