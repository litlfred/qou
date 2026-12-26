Let $R$ be a commutative ring and let $B$ be an $R$-algebra with a finite family $(e_\lambda)$ of pairwise orthogonal idempotents whose sum is $1$. Let $\mu_\lambda \in R$ and put $\Delta = \sum_\lambda \mu_\lambda e_\lambda$. Then:

1. $\Delta\, e_\lambda = \mu_\lambda e_\lambda$ for every $\lambda$;
2. $p(\Delta) = \sum_\lambda p(\mu_\lambda)\, e_\lambda$ for every polynomial $p \in R[X]$;
3. for every sequence $(a_n)$ in $R$ and every $N \geq 0$,
$$
  \sum_{n=0}^{N} a_n \Delta^n
  = \sum_\lambda \Bigl( \sum_{n=0}^{N} a_n \mu_\lambda^n \Bigr) e_\lambda .
$$

When $R$ carries divided powers $t^{[n]}$ of a time parameter $t$, the choice $a_n = (-1)^n t^{[n]}$ makes the left side the heat series of $\Delta$ truncated at order $N$, and each block then carries the truncated heat series of its own eigenvalue $\mu_\lambda$.
