Let $K$ be a commutative ring in which every positive integer is a unit. Let $\int$ be formal integration on $K[[t]]$, $t^n \mapsto t^{n+1}/(n+1)$. For a power series $f$ whose constant term is a unit, put
$$
  \log f = \int f' f^{-1} .
$$

1. $\log(fg) = \log f + \log g$, $\log 1 = 0$ and $\log(f^n) = n \log f$.
2. $\log(1 + t) = \sum_{k \ge 1} (-1)^{k+1} t^k/k$.
3. Let $L(t) = \log(1 + t)$. Then in $K[[X, Y]]$,
$$
  L(X + Y + XY) = L(X) + L(Y).
$$
So $L$ is a homomorphism of formal group laws from the [multiplicative law](#prop:gm-formal-group-law) $\widehat{\mathbb{G}}_m$ to the additive law $\widehat{\mathbb{G}}_a$, $F(X, Y) = X + Y$.

Here $\log$ is a power series, defined by algebra alone. No analytic logarithm is used.
