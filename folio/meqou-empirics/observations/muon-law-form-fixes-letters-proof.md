Each letter contributes one factor that vanishes at $X = 1$, and its weight is the degree of that factor. A product remembers both the number of its factors and their total degree. For the square $(1 - X)^2$ these two numbers leave only one possibility.

*Item 1.* A shift by $a$ steps multiplies the mass by $p^a$, so dividing out one letter multiplies it by $1 - p^a$. Do this once for each letter.

*Item 2.* The factor $1 - X^{a}$ has degree $a$, and $\mathbb{Z}[X]$ has no zero divisors, so the product has degree $a_1 + \dots + a_d$. If it equals $(1 - X)^2$, the weights add up to $2$. Since each is at least $1$, there is either one letter of weight two or two letters of weight one. The first is impossible: at $X = -1$ the polynomial $1 - X^2$ is $0$ and $(1 - X)^2$ is $4$. The second gives $(1 - X)^2$.

*Item 3.* Both sides of the equation are values at $p$ of polynomials with integer coefficients. If $p$ is a root of no nonzero such polynomial, then equal values mean equal polynomials, and item 2 applies.

*Item 4.* Put $X = 1$. The left side becomes $0$ and the right side $1$, which differ in $R \ne 0$.

*Item 5.* Multiply out the right side. The cross terms are $q^{-(n-1)} + q^{-(n+1)} = (q + q^{-1})\,q^{-n}$, and the last term is $q^{-2n}$. $\square$
