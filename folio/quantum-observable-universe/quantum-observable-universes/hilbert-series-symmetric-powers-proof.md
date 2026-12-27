Everything follows from the recursion of the quantum integers, read coefficient by coefficient.

**Item 1.** The recursion says that each coefficient of $S = \sum_n [n+1]t^n$ is $q + q^{-1}$ times the one before it, minus the one two places before. Multiplying $S$ by $1 - (q+q^{-1})t + t^2$ forms exactly this combination, so every coefficient of the product from $t^2$ on is $0$. The first two are $[1] = 1$ and $[2] - (q+q^{-1}) = 0$. The quadratic is $(1 - qt)(1 - q^{-1}t)$, because $q\,q^{-1} = 1$. The two factors belong to the two weights of the doublet: a symmetric power is spanned by the monomials in two weight vectors, and each factor counts the powers of one of them.

**Item 2.** Put $t = -o$. The signed series $w_0$ satisfies $w_0\,(1 + qo)(1 + q^{-1}o) = 1$ by item 1. An inverse in a commutative ring is unique: if also $w\,(1 + qo)(1+q^{-1}o) = 1$, then $w = w\cdot(w_0(1+qo)(1+q^{-1}o)) = w_0$. So the product determines all coefficients, and conversely a series with these coefficients is $w_0$.

**Item 3.** At $q = 1$ the recursion is $[n+2] = 2[n+1] - [n]$ with $[0] = 0$ and $[1] = 1$, whose solution is $[n] = n$. Item 2 then reads $w\,(1+o)^2 = 1$.

**Item 4.** The series $(1+o)^{-2}$ is the signed series at $q = 1$, so its first coefficient is $-2$. If $-2 = -(q + q^{-1})$, multiplication by $q$ gives $q^2 - 2q + 1 = 0$. In a ring without nilpotent elements this means $q = 1$. $\square$
