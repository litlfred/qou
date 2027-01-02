The monomial $X^{c(s)}$ has coefficient $1$ at $X^{c(s)}$ and $0$ elsewhere. Taking the coefficient of $X^m$ is additive, so in $Z$ it adds $1$ for each $s$ with $c(s) = m$ and $0$ for every other $s$. That count is part 1. Part 2 is the case where no point has cost $m$: the count is over an empty set.

For part 3, write $c_0 = c(s_0)$. By part 1 the coefficient of $X^{c_0}$ is the number of points of cost $c_0$, and $s_0$ is one of them, so the coefficient is at least $1$. In particular $Z \ne 0$, and the lowest power of $X$ in $Z$ is at most $c_0$. Every point has cost at least $c_0$, because $s_0$ is a ground state. So for $m < c_0$ every point costs more than $m$, and by part 2 the coefficient of $X^m$ is $0$. The lowest power is therefore exactly $c_0$.

All of this happens in $\mathbb{Z}[X]$. No value of $q$ is chosen and nothing is divided, which is why the statement belongs before transcription. Reading $X = q^{-1}$ and letting $q \to \infty$ only names which term is leading.
