*Let $A$ be a commutative ring, let $I \subseteq A$ be an ideal equipped with a divided-power structure $\gamma = (\gamma_n)_{n \ge 0}$ \cite{berthelot1974}, and let $a, h \in I$. Write*
$$
  q \;=\; \exp_\gamma(aX) \;=\; \sum_{n \ge 0} \gamma_n(a)\,X^n \;\in\; A[[X]],
  \qquad
  L_\gamma(h) \;=\; \sum_{n \ge 1} (n - 1)!\,\gamma_n(h)\,X^n \;\in\; A[[X]].
$$
*No factorial is inverted in either series. Then:*

1. *$q$ is a unit in $A[[X]]$, with $q \cdot \exp_\gamma(-aX) = 1$, so $q^{-1} = \exp_\gamma(-aX)$.*
2. *$1 - q^{-1} = \sum_{n \ge 1} (-1)^{n+1}\,\gamma_n(a)\,X^n$, and $q\,(1 - q^{-1}) = q - 1$.*
3. *For all $V, M \in A$,*
   $$
     M\,(1 - q^{-1})^2 \;=\; V
     \quad\Longleftrightarrow\quad
     M\,(q - 1)^2 \;=\; V\,q^2.
   $$
4. *$\dfrac{d}{dX}\,q = a\,q$, and $(1 - hX)\,\dfrac{d}{dX}\,L_\gamma(h) = h$.*

Over a $\mathbb{Q}$-algebra, $\gamma_n(x) = x^n / n!$ identifies $q = e^{aX}$ and $L_\gamma(h) = -\log(1 - hX)$ with constant terms $1$ and $0$.

In particular, the Jackson variable $\hbar_q = 1 - q^{-1}$ and the logarithm $\ln q = -\log(1 - \hbar_q) = \sum_{n \ge 1} (n - 1)!\,\hbar_q^{[n]}$ are integral divided-power series of each other. Item (3) is the cleared form of an equation $M = V/\hbar_q^2$; it requires no inverse of $\hbar_q$, which is not a unit.
