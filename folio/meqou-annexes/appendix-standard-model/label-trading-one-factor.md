The five strands are of two kinds, colour and weak isospin. Consider a crossing that acts on one strand $v$ of the first kind and one strand $w$ of the second by
$$
  v \otimes w \mapsto \beta\, w \otimes v + \kappa\, v \otimes w, \qquad
  w \otimes v \mapsto \gamma\, v \otimes w + \kappa'\, w \otimes v .
$$
The terms with $\kappa$ and $\kappa'$ are the *label trading*: the two places are crossed, but the kinds stay where they were. The four coefficients are the same for all labels of a kind. Now take two strands of the first kind in a state that their own crossing multiplies by $p$, and add one strand of the second kind. With $o$ for the odd strand and $\bullet$ for the two like ones, the words $\bullet\bullet o$, $\bullet o\,\bullet$ and $o\bullet\bullet$ have coefficients $x, y, z$. The swaps of neighbouring places act on them by
$$
  \sigma_1(x, y, z) = (p x,\ \kappa y + \gamma z,\ \beta y + \kappa' z), \qquad
  \sigma_2(x, y, z) = (\kappa x + \gamma y,\ \beta x + \kappa' y,\ p z).
$$
For two strands of the second kind and one of the first, $\beta, \kappa$ change places with $\gamma, \kappa'$. Say that $p$ *braids* with the odd strand if $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$.

Let $R$ be a commutative ring, with $p, x, y, z, \kappa, \kappa', r, s$ in $R$ and units $\beta, \gamma$.

1. **The braid relation.** $p$ braids with the odd strand if and only if $\kappa\kappa' = 0$, $\kappa(p^2 - \kappa p - \beta\gamma) = 0$ and $\kappa'(p^2 - \kappa' p - \beta\gamma) = 0$.
2. **Trading leaves one pair of factors.** Let $R$ be linearly ordered. Let $a > 0 > b$ be the factors of the symmetric and antisymmetric pairs of the first kind, and $a' > 0 > b'$ those of the second kind. If all four braid with the odd strand and $\kappa \neq 0$, then $a = a'$, $b = b'$, $\kappa = a + b$ and $\beta\gamma = -ab$. If $\kappa' \neq 0$ instead, exchange the two kinds.
3. **Without trading there is no condition.** If $\kappa = \kappa' = 0$, every $p$ braids with the odd strand, for all $\beta$ and $\gamma$.
4. **Unlike pairs.** If the crossing multiplies the state $y\, v \otimes w + z\, w \otimes v$ by $x$, and $y$ is not a zero divisor, then $(x - \kappa)(x - \kappa') = \beta\gamma$. Without trading this says $x^2 = \beta\gamma$, the double crossing.
5. **The exponents.** Take the entries of [the table of exponents](#prop:strand-order-coupling-ratio) and give the part of the colour exponents that comes from the simple factor a weight $s$. If $36$ is not a zero divisor, the symmetric entries $9(1 + r)$ and $12s + 4r$ agree and the antisymmetric entries $9(r - 3)$ and $4r - 24s$ agree if and only if $s = 1$ and $5r = 3$.

The weight $s = 1$ means that colour and weak isospin cross with the same $q$ and in the same direction. Majid and Markl \cite[Theorem 2.7]{majid-markl1996-glueing} list the conditions for two solutions of the braid relation over a field, with crossing maps both ways and a trading map one way, to give one solution on the sum. When only one of $\kappa, \kappa'$ is nonzero, item 1 is the case of their condition (VI) or (VI)$'$ with scalar trading. For $\beta = \gamma = 1$ item 3 is their direct sum \cite[Example 2.8]{majid-markl1996-glueing}.

*Volume 0 core:* Standard Model specialization of Volume 0 [label-trading braid crossing forces a common eigenvalue pair across both split-bundle blocks](#meqou-foundations:prop:split-bundle-label-trading-one-factor) (identifying the two strand kinds as colour and weak isospin).
