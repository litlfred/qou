*Let $A$ be a commutative ring with a divided-power structure $\gamma$ on an ideal $I$ \cite{berthelot1974}, and let $a \in I$. For any sequence $b = (b_n)_{n \ge 0}$ in $A$, write*
$$
  F_b \;=\; \sum_{n \ge 0} b_n\,\gamma_n(a)\,X^n \;\in\; A[[X]],
  \qquad
  (b \star c)_n \;=\; \sum_{i+j=n} \binom{n}{i}\,b_i\,c_j.
$$
*Over a $\mathbb{Q}$-algebra, $\gamma_n(a) = a^n/n!$ turns $F_b$ into the exponential generating function $\sum_n b_n (aX)^n/n!$. Then:*

1. *$F_b\,F_c = F_{b \star c}$, and $\dfrac{d}{dX}\,F_b = a\,F_{(b_{n+1})}$.*
2. *(Moments and cumulants.) If $\mu_{n+1} = \sum_{i+j=n}\binom{n}{i}\,\kappa_{i+1}\,\mu_j$ for all $n \ge 0$, then $F_\mu' = F_\kappa'\,F_\mu$.*
3. *(Involutions.) With $I(0) = I(1) = 1$ and $I(n + 2) = I(n + 1) + (n + 1)\,I(n)$, the series $F_I = \sum_{n \ge 0} I(n)\,\gamma_n(a)\,X^n$ satisfies $F_I' = (a + a^2 X)\,F_I$.*
4. *(Todd series.) If $\sum_{i+j=n,\, j \ge 1} (-1)^{j+1}\binom{n}{i}\,b_i = [n = 1]$ for all $n \ge 0$, then $F_b \cdot \bigl(1 - \exp_\gamma(-aX)\bigr) = aX$. Over $\mathbb{Q}$, $b_n = B'_n$ ($B'_1 = +\tfrac12$) solves this recursion, giving $\sum_{n \ge 0} B'_n t^n / n! = t / (1 - e^{-t})$ for $t = aX$.*

Every coefficient in items (1)--(4) is an integer combination; no factorial is inverted. In item (4), the Bernoulli numbers appear only as the solution of an integer recursion, which is where their denominators come from.
