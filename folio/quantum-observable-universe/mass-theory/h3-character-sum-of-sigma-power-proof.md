The whole computation rests on one observation: $\sigma_1$ satisfies the quadratic $x^2 = hx + 1$, so every power of $\sigma_1$ is a combination of $\sigma_1$ and $1$, and the same combination works for any element that satisfies that quadratic.

**The recursion.** Multiplying $\sigma_1^n = a_n\sigma_1 + b_n$ by $\sigma_1$ and using $\sigma_1^2 = h\sigma_1 + 1$ gives $\sigma_1^{n+1} = a_n(h\sigma_1 + 1) + b_n\sigma_1 = (a_n h + b_n)\sigma_1 + a_n$, which is the stated recursion. The argument used nothing about $\sigma_1$ except the quadratic, so for every $x$ in a commutative ring with $x^2 = hx + 1$ it gives $x^n = a_n x + b_n$.

**The two eigenvalues.** Both $q$ and $-q^{-1}$ are roots of $x^2 = hx + 1$: their sum is $q - q^{-1} = h$ and their product is $-1$. Hence $q^n = a_n q + b_n$ and $(-q^{-1})^n = -a_n q^{-1} + b_n$.

**The characters.** In Young's seminormal basis \cite{hoefsmit1974} $\sigma_1$ acts diagonally on each irreducible block. It acts by $q$ on a standard tableau with $1$ and $2$ in the same row and by $-q^{-1}$ on one with $1$ and $2$ in the same column. The block $(3)$ has one tableau, of the first kind, and $(1,1,1)$ has one, of the second kind. The block $(2,1)$ has two tableaux, one of each kind. So $\sigma_1^n$ has trace $q^n$, $(-q^{-1})^n$ and $q^n + (-q^{-1})^n$ on the three blocks. The previous step rewrites the first two. Adding them gives $a_n(q - q^{-1}) + 2b_n = a_n h + 2b_n$ for the third, which proves item 1.

**The weighted sum.** Item 2 substitutes item 1 term by term into $\sum_\lambda W_\lambda \chi_\lambda(\sigma_1^n)$. The weights enter linearly and play no part in the identity, so it holds for any weights, the Plancherel weights included.
