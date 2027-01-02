The divided-power axioms give $\gamma_i(a)\gamma_j(a) = \binom{i+j}{i}\gamma_{i+j}(a)$ and $(n + 1)\gamma_{n+1}(a) = a\gamma_n(a)$.

*Item 1.* Comparing $X^n$-coefficients gives $(F_b F_c)_n = \sum_{i+j=n} b_i c_j \binom{n}{i}\gamma_n(a) = (b \star c)_n \gamma_n(a)$, and $(F_b')_n = (n + 1)b_{n+1}\gamma_{n+1}(a) = a\,b_{n+1}\gamma_n(a)$.

*Item 2.* By item 1, $F_\mu' = a F_{(\mu_{n+1})}$ and $F_\kappa' F_\mu = a F_{(\kappa_{n+1}) \star \mu}$; the recurrence equates the two coefficient sequences.

*Item 3.* The $X^0$-coefficient of both sides is $a$. For $k \ge 0$, the $X^{k+1}$-coefficient of $(a + a^2 X)F_I$ is $a I(k+1)\gamma_{k+1}(a) + a^2 I(k)\gamma_k(a) = a\bigl(I(k+1) + (k+1)I(k)\bigr)\gamma_{k+1}(a) = a I(k+2)\gamma_{k+1}(a)$, matching $(F_I')_{k+1}$.

*Item 4.* By [the divided-power exponential theorem](#thm:dp-exponential-and-logarithm), $1 - \exp_\gamma(-aX) = F_c$ with $c_0 = 0$ and $c_j = (-1)^{j+1}$ ($j \ge 1$). By item 1, $F_b F_c = F_{b \star c}$, whose $X^n$-coefficient vanishes for $n \ne 1$ and equals $1 \cdot \gamma_1(a) = a$ at $n = 1$, giving $aX$.

Over a $\mathbb{Q}$-algebra, $n!\,\gamma_n(a) = a^n$ gives $\gamma_n(a) = a^n/n!$, which is the exponential form of each statement. In (2) and (3), the differential equation with its constant term determines the series uniquely over $\mathbb{Q}$, so it equals the stated exponential. In (4), multiply the Bernoulli series $\sum_n B'_n t^n/n! = t/(1 - e^{-t})$ by $1 - e^{-t}$ and compare the coefficients of $t^n$. After multiplication by $n!$ this is the recursion for $b_n = B'_n$. $\square$
