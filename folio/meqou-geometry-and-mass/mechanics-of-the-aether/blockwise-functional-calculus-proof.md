Orthogonal idempotents turn multiplication by $\Delta$ into multiplication by a scalar on each block. Once that is known, any expression built from $\Delta$ by sums and products can be evaluated one block at a time, and the condition $\sum_\lambda e_\lambda = 1$ puts the blocks back together.

*Each block is an eigenspace.* Multiply $\Delta = \sum_\kappa \mu_\kappa e_\kappa$ on the right by $e_\lambda$. The terms with $\kappa \neq \lambda$ vanish by orthogonality, and the remaining term is $\mu_\lambda e_\lambda^2 = \mu_\lambda e_\lambda$. This is part 1.

*Polynomials.* Applying part 1 repeatedly gives $\Delta^n e_\lambda = \mu_\lambda^n e_\lambda$, and by linearity $p(\Delta)\, e_\lambda = p(\mu_\lambda)\, e_\lambda$ for every polynomial $p$. Summing over $\lambda$ and using $\sum_\lambda e_\lambda = 1$ on the left gives part 2.

*Truncated series.* The sum $\sum_{n \leq N} a_n \Delta^n$ is the value at $\Delta$ of the polynomial $\sum_{n \leq N} a_n X^n$, so part 3 is part 2 for this polynomial. The coefficients $a_n$ are arbitrary elements of $R$. This is why no factorial has to be inverted: the divided powers $t^{[n]}$ are supplied as coefficients, never computed as $t^n / n!$. The sum is finite, so no convergence is needed either. $\square$
