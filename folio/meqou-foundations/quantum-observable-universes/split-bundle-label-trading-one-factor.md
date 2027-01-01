Consider a split five-strand bundle of two strand kinds (type $1$ and type $2$) over a commutative ring $R$, with a mixed crossing acting on one strand $v$ of the first kind and one strand $w$ of the second kind by
$$
  v \otimes w \mapsto \beta\, w \otimes v + \kappa\, v \otimes w,
  \qquad
  w \otimes v \mapsto \gamma\, v \otimes w + \kappa'\, w \otimes v,
$$
where $\beta, \gamma \in R^{\times}$ are units and $\kappa, \kappa' \in R$ are the *label-trading* coefficients (crossing the two positions while keeping the kinds in place), independent of the internal labels within each kind. Take two strands of the first kind in an eigenstate of their own crossing with factor $p \in R$, and add one strand of the second kind. On the coefficients $(x, y, z) \in R^3$ of the words $\bullet\bullet\circ$, $\bullet\circ\bullet$, and $\circ\bullet\bullet$, adjacent crossings act by
$$
  \sigma_1(x, y, z) = (p x,\; \kappa y + \gamma z,\; \beta y + \kappa' z),
  \qquad
  \sigma_2(x, y, z) = (\kappa x + \gamma y,\; \beta x + \kappa' y,\; p z),
$$
with $(\beta, \kappa)$ and $(\gamma, \kappa')$ exchanged for two strands of the second kind and one of the first. Say that $p$ *braids* with the odd strand when $\sigma_1 \sigma_2 \sigma_1 = \sigma_2 \sigma_1 \sigma_2$.

1. *(Braid relation.)* $p$ braids with the odd strand if and only if $\kappa \kappa' = 0$, $\kappa(p^2 - \kappa p - \beta\gamma) = 0$, and $\kappa'(p^2 - \kappa' p - \beta\gamma) = 0$.
2. *(Trading leaves one pair of factors.)* Let $R$ be linearly ordered. Let $a > 0 > b$ be the symmetric-channel and exclusion-channel factors of pairs of the first kind, and $a' > 0 > b'$ those of the second kind. If all four braid with the odd strand and $\kappa \neq 0$, then $a = a'$, $b = b'$, $\kappa = a + b$, and $\beta\gamma = -a b$ (and symmetrically if $\kappa' \neq 0$, exchanging the two kinds).
3. *(Without trading there is no condition.)* When $\kappa = \kappa' = 0$, every $p \in R$ braids with the odd strand for all units $\beta, \gamma$.
4. *(Unlike pairs.)* If the mixed crossing multiplies $y\,v \otimes w + z\,w \otimes v$ by $x \in R$ and $y$ is not a zero divisor, then $(x - \kappa)(x - \kappa') = \beta\gamma$. Without trading ($\kappa = \kappa' = 0$) this says $x^2 = \beta\gamma$, the double crossing.
5. *(Exponent matching.)* Giving the simple-factor contribution of the rank-$3$ exponents a weight $s \in R$ alongside $r \in R$, if $36$ is not a zero divisor in $R$, then the symmetric entries $9(1 + r) = 12 s + 4 r$ and the exclusion-channel entries $9(r - 3) = 4 r - 24 s$ hold simultaneously if and only if $s = 1$ and $5 r = 3$.

> **Scope.** The weight $s = 1$ means that the two strand kinds cross with the same parameter $q$ and in the same direction. Majid and Markl \cite[Theorem 2.7]{majid-markl1996-glueing} classify when two solutions of the braid relation over a field, with crossing maps both ways and a trading map one way, glue into a single solution on the direct sum: when only one of $\kappa, \kappa'$ is non-zero, item 1 is their condition (VI) or (VI)$'$ specialized to scalar trading, and at $\beta = \gamma = 1$ item 3 is their direct-sum braiding \cite[Example 2.8]{majid-markl1996-glueing}.
