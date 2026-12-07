The idea is that $[n]_q$ only looks like a ratio. The denominator $q - q^{-1}$ vanishes at $q = 1$, which hides what happens there. But the numerator vanishes there too, and the quotient is a polynomial that can simply be evaluated at $q = 1$. Once that is seen, the limit is a substitution rather than an analytic estimate.

For $n \ge 1$, the factor $q - q^{-1}$ divides $q^n - q^{-n}$ exactly, by the geometric sum:

$$
[n]_q = \frac{q^{n} - q^{-n}}{q - q^{-1}} = q^{n-1} + q^{n-3} + \cdots + q^{-(n-1)} .
$$

The right side has $n$ terms, each a power of $q$. So for $q \neq 1$, $[n]_q$ agrees with a Laurent polynomial. A Laurent polynomial is continuous at $q = 1$, and its value there counts its terms, because every power of $q$ becomes $1$. This is how the classical integer $n$ reappears: $[n]_q$ is $n$ copies of $1$, each spread out into a different power of $q$. The cases $[0]_q = 0$ and $[-n]_q = -[n]_q$ extend this to every $n \in \mathbb{Z}$, so $\lim_{q \to 1}[n]_q = n$.

The Casimir eigenvalue is a product of two quantum integers, and a limit of a product is the product of the limits, so $[j]_q[j+1]_q \to j(j+1)$. The $q$-deformed spectrum thus specialises term by term to the classical angular-momentum spectrum. $\square$
