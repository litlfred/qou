*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the divided-power exponential and logarithm theorem](#meqou-geometry-and-mass:thm:dp-exponential-and-logarithm); this annex entry preserves the original cross-reference target and annex context.

Let $A$ be a commutative ring, $I \subseteq A$ an ideal with a divided-power structure $\gamma = (\gamma_n)_{n \ge 0}$, and $a, h \in I$. Write
$$
  q \;=\; \exp_\gamma(aX) \;=\; \sum_{n \ge 0} \gamma_n(a)\, X^n \;\in\; A[[X]],
  \qquad
  L_\gamma(h) \;=\; \sum_{n \ge 1} (n-1)!\,\gamma_n(h)\, X^n \;\in\; A[[X]].
$$
No factorial is inverted in either series.

*Then:*

1. *$q$ is a unit, with $q \cdot \exp_\gamma(-aX) = 1$, so $q^{-1} = \exp_\gamma(-aX)$.*
2. *$1 - q^{-1} = \sum_{n \ge 1} (-1)^{n+1}\, \gamma_n(a)\, X^n$, and $q\,(1 - q^{-1}) = q - 1$.*
3. *For all $V, M \in A$,*
$$
  M\,(1 - q^{-1})^2 \;=\; V
  \quad\Longleftrightarrow\quad
  M\,(q - 1)^2 \;=\; V\, q^2 .
$$
4. *$\dfrac{d}{dX}\, q = a\, q$, and $(1 - hX)\, \dfrac{d}{dX}\, L_\gamma(h) = h$.*

Over a $\mathbb{Q}$-algebra, $\gamma_n(x) = x^n/n!$ and the two differential equations in (4), with constant terms $1$ and $0$, identify $q = e^{aX}$ and $L_\gamma(h) = -\log(1 - hX)$. So the Jackson variable $\hbar_q = 1 - q^{-1}$ and the logarithm $\ln q = -\log(1 - \hbar_q) = \sum_{n \ge 1} (n-1)!\, \hbar_q^{[n]}$ are integral divided-power series of each other. Item (3) is the cleared form of an equation $M = V/\hbar_q^2$; it needs no inverse of $\hbar_q$, which is not a unit.

The divided-power Hurwitz ring of [the denominator-free formulations](#thm:denominator-free-commring-formulations) is the universal case: there $\gamma_n(u) = u^{[n]}$ and item (2) reads $1 - q^{-1} = \sum_{n \ge 1} (-1)^{n+1} u^{[n]}$.
