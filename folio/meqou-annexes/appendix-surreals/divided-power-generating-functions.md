*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the divided-power generating-function theorem](#meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants); this annex entry preserves the original cross-reference target and annex context.

Let $A$ be a commutative ring with a divided-power structure $\gamma$ on an ideal $I$, and let $a \in I$. For a sequence $b = (b_n)_{n \ge 0}$ in $A$ write
$$
  F_b \;=\; \sum_{n \ge 0} b_n\, \gamma_n(a)\, X^n \;\in\; A[[X]],
  \qquad
  (b \star c)_n \;=\; \sum_{i + j = n} \binom{n}{i}\, b_i\, c_j .
$$
Over a $\mathbb{Q}$-algebra $\gamma_n(a) = a^n/n!$, so $F_b = \sum_n b_n (aX)^n/n!$ is the exponential generating function of $b$, and $\exp_\gamma(aX) = e^{aX}$.

*Then:*

1. *$F_b\, F_c = F_{b \star c}$, and $\dfrac{d}{dX} F_b = a\, F_{(b_{n+1})_n}$.*
2. *(Moments and cumulants.) If $\mu_{n+1} = \sum_{i+j=n} \binom{n}{i}\, \kappa_{i+1}\, \mu_j$ for all $n$, then $F_\mu' = F_\kappa'\, F_\mu$. Over a $\mathbb{Q}$-algebra, with $\mu_0 = 1$ and $\kappa_0 = 0$, this is $F_\mu = \exp F_\kappa$.*
3. *(Involutions.) With $I(0) = I(1) = 1$ and $I(n+2) = I(n+1) + (n+1)\, I(n)$, the series $F_I = \sum_n I(n)\, \gamma_n(a)\, X^n$ satisfies $F_I' = (a + a^2 X)\, F_I$. Over a $\mathbb{Q}$-algebra this is*
$$
  \sum_{n \ge 0} I(n)\, \frac{(aX)^n}{n!} \;=\; \exp\!\Big(aX + \frac{(aX)^2}{2}\Big).
$$
4. *(Todd series.) If $\sum_{i+j=n,\ j \ge 1} (-1)^{j+1} \binom{n}{i}\, b_i = [n = 1]$ for all $n$, then $F_b \cdot (1 - \exp_\gamma(-aX)) = aX$. Over $\mathbb{Q}$ the recursion is solved by $b_n = B'_n$ ($B'_1 = +\tfrac12$), giving*
$$
  \sum_{n \ge 0} B'_n\, \frac{t^n}{n!} \;=\; \frac{t}{1 - e^{-t}}, \qquad t = aX .
$$

Every coefficient in items (1)–(4) is an integer combination; no factorial is inverted. In item (4) the Bernoulli numbers appear only as the solution of an integer recursion, which is where their denominators come from.
