*Let $R$ be a commutative ring and let $q \in R$ be a unit with inverse $q^{-1}$ ($q\,q^{-1} = 1$). Then:*

1. *For any $a, b \in R$ satisfying the quadratic Hecke relation $(\sigma - q)(\sigma + q^{-1}) = 0$, their product $a b$ satisfies the cubic relation*
   $$
     (a b - q^2)(a b + 1)(a b - q^{-2}) \;=\; 0.
   $$
2. *In the diagonal product model on $R^3$ with $a = (q, q, -q^{-1})$ and $b = (q, -q^{-1}, -q^{-1})$ (each satisfying $(\sigma - q)(\sigma + q^{-1}) = 0$ coordinatewise), if $R$ is nontrivial and the three eigenvalue differences $q^2 + 1$, $q^2 - q^{-2}$, and $1 + q^{-2}$ are units in $R$, then $a b$ satisfies no monic quadratic relation $(a b)^2 + c\,(a b) + d = 0$ with $c, d \in R$, and in particular does not satisfy the Hecke relation $(x - q)(x + q^{-1}) = 0$.*

Working in a commutative ring loses nothing because two crossings $\check R_V$ and $\check R_W$ on distinct tensor factors of a composite strand $V \otimes W$ commute and generate a commutative subalgebra; the three unit conditions hold simultaneously whenever $q^4 - 1$ is a unit, since $q^2 - q^{-2} = q^{-2}(q^4 - 1)$ and $1 + q^{-2} = q^{-2}(q^2 + 1)$ with $q^4 - 1 = (q^2 - 1)(q^2 + 1)$. Whenever both tensor factors carry non-trivial **symmetric** ($q$) and **exclusion** ($-q^{-1}$) eigenspaces, $\check R_V \otimes \check R_W$ attains all three product eigenvalues $(q^2, -1, q^{-2})$ of item 2, so the composite strand does not carry a generator of a single quadratic Hecke tower and the single Ocneanu trace of [the level-three Ocneanu row cap](#prop:ocneanu-trace-level-three-row-cap) does not apply to it directly.

> **Scope.** This shows that a product-strand reading requires coupling data beyond a single Hecke tower. It does not show that no such data exists: a braided product of the two representation categories remains well defined, and a product of two traces, one on each factor of $H_n(q) \otimes H_n(q)$, is not excluded.
