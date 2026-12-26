*Item 1.* The key fact is that $x_i - x_{i+1}$ divides $f - s_i f$ for every polynomial $f$. This holds for constants, where $f - s_i f = 0$, and it survives sums. It also survives multiplication by a variable $x_k$, because
$$
f x_k - s_i(f x_k) = (f - s_i f)\,x_k + s_i f\,(x_k - s_i x_k),
$$
and $x_k - s_i x_k$ is $0$, $x_i - x_{i+1}$ or $x_{i+1} - x_i$. So write $f - s_i f = (x_i - x_{i+1})\,h$. Then
$$
x_i f - x_{i+1}\, s_i f = x_i (f - s_i f) + (x_i - x_{i+1})\, s_i f = (x_i - x_{i+1})\bigl(x_i h + s_i f\bigr),
$$
and $T_i f = (Q - 1)(x_i h + s_i f) + s_i f$ is a polynomial. Additivity is clear from the formula. Since $e_k$ is symmetric, $s_i(e_k f) = e_k\, s_i f$, and $e_k$ factors out of both terms of $T_i(e_k f)$.

*Item 2.* Checking the relations requires division by the differences $x_a - x_b$, but only by them. So the computation takes place in the ring $P[D^{-1}]$, where $D = \prod_{a \ne b} (x_a - x_b)$. This $D$ is symmetric, because a permutation only reorders the factors, so every permutation of the variables extends to $P[D^{-1}]$. No $x_a - x_b$ is a zero divisor, over any $R$: the invertible substitution $x_a \mapsto x_a + x_b$ carries it to the variable $x_a$. So $D$ is not a zero divisor, $P$ sits inside $P[D^{-1}]$, and each $x_a - x_b$ divides $D$ and becomes a unit there. On $P[D^{-1}]$ the operator has the form $T_i f = \alpha_i f + \beta_i\, s_i f$ with
$$
\alpha_i = \frac{(Q - 1)\, x_i}{x_i - x_{i+1}}, \qquad \beta_i = 1 - \frac{(Q - 1)\, x_{i+1}}{x_i - x_{i+1}} .
$$
A composite of such operators is a sum of terms (coefficient)$\,\cdot\,w f$ over permutations $w$. On a coefficient, $s_i$ swaps $x_i$ and $x_{i+1}$ and fixes $Q$. Each relation then says that the two sides have the same coefficient in front of each $w f$, which is an identity between rational functions in three variables at most.

For the quadratic relation only the permutations $1$ and $s_i$ occur. Expanding $T_i(T_i f)$ with $s_i^2 = 1$, $s_i x_i = x_{i+1}$ and $s_i\bigl(1/(x_i - x_{i+1})\bigr) = -1/(x_i - x_{i+1})$ gives one identity for the coefficient of $f$ and one for the coefficient of $s_i f$; after clearing the denominator both are polynomial identities, and together they say $T_i^2 f = (Q - 1)\,T_i f + Q f$. For the braid relation six permutations of $x_i, x_{i+1}, x_{i+2}$ occur, the inverses $1/(x_a - x_b)$ of the three differences are permuted among themselves (up to sign) by $s_i$ and $s_{i+1}$, and $s_i s_{i+1} s_i = s_{i+1} s_i s_{i+1}$ matches the longest terms. The coefficients then agree after clearing the three denominators. For $|i - j| \ge 2$ the two operators involve disjoint variables, each fixes the other's coefficients, and $s_i s_j = s_j s_i$, so they commute. Since $P$ embeds in $P[D^{-1}]$, the relations hold on $P$.

*Item 3.* An element of $(e_1, e_2, e_3)$ is $e_1 a_1 + e_2 a_2 + e_3 a_3$. By item 1, its image is $e_1 T_i a_1 + e_2 T_i a_2 + e_3 T_i a_3$, which again lies in the ideal. Nothing here uses that there are five variables, or which symmetric polynomials generate the ideal: every symmetric polynomial factors out of $T_i$ as $e_k$ does.

*Item 4.* At $Q = 1$ the first term of $T_i$ has the factor $Q - 1 = 0$, so $T_i f = s_i f$.
