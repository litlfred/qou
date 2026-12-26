For a rational number $\kappa$ write $\kappa = a/b$ in lowest terms, with $a \in \mathbb{Z}$ and $b \ge 1$, and put $\operatorname{den}(\kappa) = b$.

Let $x$ be a real number that is algebraic over $\mathbb{Q}$, and let $\varepsilon > 0$ be a real number. Then only finitely many rational numbers $\kappa$ satisfy
$$
  |\kappa - x| \le \operatorname{den}(\kappa)^{-(2+\varepsilon)} .
$$
Equivalently, the denominators of the solutions are bounded: it is not the case that for every $N \in \mathbb{N}$ some solution $\kappa$ has $\operatorname{den}(\kappa) \ge N$.

This is Roth's theorem \cite{roth1955}. Roth states it for irrational algebraic $x$. For rational $x = a_0/b_0$ it is elementary: a rational $\kappa \ne x$ has $|\kappa - x| \ge 1/(b_0 \operatorname{den}(\kappa))$, so every solution other than $x$ itself has $\operatorname{den}(\kappa)^{1+\varepsilon} \le b_0$. The statement above covers both cases at once.
