Everything follows from evaluating the expansion $\tau = \sum_\lambda y_\lambda \chi_\lambda$ at suitable elements.

*Part 1.* At $x = 1$: $1 = \tau(1) = \sum_\lambda y_\lambda\,\chi_\lambda(1) = \sum_\lambda y_\lambda\,d_\lambda = \sum_\lambda m_\lambda$.

*Part 2.* For each $\lambda$, $m_\lambda\,\chi_\lambda(x)\,d_\lambda^{-1} = y_\lambda\,\chi_\lambda(x)\,(d_\lambda d_\lambda^{-1}) = y_\lambda\,\chi_\lambda(x)$; summing gives $\tau(x)$.

*Part 3.* If the characters agree on every block, the two expansions agree term by term.

*Part 4.* Since $\chi_\lambda(1) = d_\lambda \ne 0$, every block lies in the character support of $1$, so $\ell_E(1)$ is the maximum of $E$ over all of $\Lambda$. The character support of any $x$ is a subset of $\Lambda$, and a maximum over a subset is at most the maximum over the whole set.

*Part 5.* $m_\lambda = y_\lambda d_\lambda$ is a product of nonnegative elements. Each term satisfies $y_\lambda\,\chi_\lambda(x) \le y_\lambda\,M d_\lambda = M\,m_\lambda$ because $y_\lambda \ge 0$, and summing with part 1 gives $\tau(x) \le M \sum_\lambda m_\lambda = M$.
