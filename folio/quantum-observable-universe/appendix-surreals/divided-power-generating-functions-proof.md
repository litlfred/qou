Two axioms of a divided-power structure do the work: $\gamma_i(a)\,\gamma_j(a) = \binom{i+j}{i}\, \gamma_{i+j}(a)$, and $\gamma_1(a) = a$. Together they give $(n+1)\,\gamma_{n+1}(a) = a\, \gamma_n(a)$.

(1) The coefficient of $X^n$ in $F_b F_c$ is $\sum_{i+j=n} b_i c_j\, \gamma_i(a)\gamma_j(a) = \sum_{i+j=n} \binom{n}{i} b_i c_j\, \gamma_n(a)$. The coefficient of $X^n$ in $F_b'$ is $(n+1)\, b_{n+1}\, \gamma_{n+1}(a) = a\, b_{n+1}\, \gamma_n(a)$.

(2) By (1), $F_\mu' = a F_{(\mu_{n+1})}$ and $F_\kappa' F_\mu = a F_{(\kappa_{n+1}) \star \mu}$. The recursion says these sequences agree.

(3) By (1), the coefficient of $X^n$ in $F_I'$ is $a\, I(n+1)\, \gamma_n(a)$. On the right, the coefficient of $X^{k+1}$ in $a^2 X F_I$ is $a^2 I(k)\gamma_k(a) = a\,(k+1)\, I(k)\, \gamma_{k+1}(a)$. Adding $a\, I(k+1)\gamma_{k+1}(a)$ and applying the recursion gives $a\, I(k+2)\gamma_{k+1}(a)$. The case $n = 0$ is $I(1) = I(0) = 1$.

(4) By [the divided-power exponential](#thm:divided-power-exp-log), $1 - \exp_\gamma(-aX) = F_c$ with $c_0 = 0$ and $c_j = (-1)^{j+1}$ for $j \ge 1$. By (1), $F_b F_c = F_{b \star c}$, and the hypothesis says $(b \star c)_n = [n = 1]$, so $F_{b \star c} = \gamma_1(a) X = aX$.

Over a $\mathbb{Q}$-algebra, $n!\,\gamma_n(a) = a^n$ gives $\gamma_n(a) = a^n/n!$, which is the exponential form of each statement. In (2) and (3), the differential equation with its constant term determines the series uniquely over $\mathbb{Q}$, so it equals the stated exponential. In (4), multiply the Bernoulli series $\sum_n B'_n t^n/n! = t/(1 - e^{-t})$ by $1 - e^{-t}$ and compare the coefficients of $t^n$. After multiplication by $n!$ this is the recursion for $b_n = B'_n$.
