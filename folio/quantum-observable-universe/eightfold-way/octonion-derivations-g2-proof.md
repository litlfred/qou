The bracket on $\mathfrak{g}_2$ is $[(A, X), (B, Y)] = \bigl([A, B] + D_{X,Y},\; AY - BX + 2\,(X \times Y)^*\bigr)$ with
$$
  D_{X,Y} Z = 3\langle Z, X\rangle Y - 3\langle Z, Y\rangle X + (\langle X, Y\rangle - \langle Y, X\rangle) Z .
$$
Put $\theta = \omega - \omega^2$. Then $\theta^* = -\theta$ and $\theta^2 = -3$, so $\theta$ is a unit and $S = R + R\theta$.

*A Lie homomorphism into derivations.* That each $\delta_{A,X}$ is a derivation and that $\delta$ sends the bracket to the commutator are polynomial identities. For $(A, 0)$ they use that $A$ is $S$-linear and skew with trace $0$, hence a derivation of the conjugated cross product.

*Injective.* If $\delta_{A,X} = 0$, its value $(0, -\theta X)$ at $(\omega, 0)$ gives $X = 0$; its value $(0, AY)$ at $(0, Y)$ then gives $A = 0$.

*Surjective.* Let $\delta \in \mathrm{Der}_R(\mathbb{O})$.

1. $\delta(1) = 2\,\delta(1)$, so $\delta$ kills $(1, 0)$ and is fixed on $S \times 0$ by $(c, Z) := \delta(\theta, 0)$. As $\delta$ kills $(\theta, 0)^2 = (-3, 0)$, $0 = (c, Z)(\theta, 0) + (\theta, 0)(c, Z) = (2\theta c, 0)$; $2$ and $\theta$ are units, so $c = 0$.
2. For $X = -(2\theta)^{-1} Z$, $\delta_{0,X}(\theta, 0) = (0, Z)$, so $\varepsilon = \delta - \delta_{0,X}$ kills $S \times 0$.
3. Leibniz on $(\theta, 0)(0, Y) = (0, \theta Y)$ and $(0, Y)(\theta, 0) = (0, -\theta Y)$ shows that the first coordinate $e$ of $\varepsilon(0, Y)$ has $-\theta e = \theta e$; as $2$ and $\theta$ are units, $e = 0$. The same products with any $b \in S$ give $\varepsilon(0, Y) = (0, AY)$ with $A$ $S$-linear.
4. Leibniz on $(0, X)(0, Y) = (-\langle X, Y\rangle, (X \times Y)^*)$ makes $A$ skew and a derivation of the conjugated cross product; for a skew map the latter is equivalent to trace $0$. So $A \in \mathfrak{su}(3)$ and $\delta = \delta_{A,X}$.
