*Let $R$ be a commutative ring, let $\lambda, v, y \in R$, and for $a, b \in R$ put*

$$
  2V(a, b) \;=\; -2\lambda v\,(a + b) + \lambda\,(a + b)^2 + 2y\,ab .
$$

1. **Swap symmetry.** *$2V(a, b) = 2V(b, a)$ for all $a, b \in R$.*
2. **Shift expansion in $b$.** *Setting $g = \lambda(b - v) + (\lambda + y)\,a$, one has $2V(a, b + d) = 2V(a, b) + 2d\,g + \lambda d^2$ for all $a, b, d \in R$.*
3. **Completion of the square and elimination of $b$.** *For all $a, b \in R$,*
   $$
     2\lambda V(a, b) \;=\; g^2 - \lambda^2 v^2 + y\,\bigl(2\lambda v\,a - (2\lambda + y)\,a^2\bigr).
   $$
   *In particular, wherever $g = 0$,*
   $$
     2\lambda V(a, b) \;=\; -\lambda^2 v^2 + y\,\bigl(2\lambda v\,a - (2\lambda + y)\,a^2\bigr).
   $$
4. **Coupled vanishing of the linear and quadratic coefficients.** *If $2\lambda v$ is not a zero divisor (left-regular) in $R$ and the linear coefficient $y\,(2\lambda v)$ vanishes, then the quadratic coefficient $-y\,(2\lambda + y)$ vanishes as well.*

> **Scope.** This tree-level algebraic argument (cf. \cite{hall-harigaya2018}) concerns the coefficients of the quartic potential alone: at this level the minimum lies at $a = 0$ when $y > 0$ and at $a = b$ when $-2\lambda < y < 0$, so a small non-zero value of $a$ requires higher-order corrections beyond the swap-symmetric tree potential; the exchange symmetry is assumed rather than derived here.
