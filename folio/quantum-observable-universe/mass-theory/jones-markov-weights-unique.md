**Proposition.** For $\mu \vdash n$ let $w_\mu$ be the cycle-type word ($\sigma_1 \cdots \sigma_{\mu_1 - 1}$, then the same word on the next $\mu_2$ strands, and so on), and let $A_{\mu\lambda} = \chi_\lambda(w_\mu)$ be the character table of $H_n(q)$, with $(\sigma - q)(\sigma + q^{-1}) = 0$, on these words. Write $Q = q^2$ and $[k]_Q = 1 + Q + \cdots + Q^{k-1}$. Then
$$\det A \;=\; \pm\, q^{-\sum_\mu (n - \mathrm{len}\,\mu)} \prod_{\mu \vdash n}\, \prod_i\, [\mu_i]_Q \qquad (3 \le n \le 5),$$
so $A$ is invertible exactly when $[k]_Q \neq 0$ for $2 \le k \le n$, the condition for $H_n(q)$ to be semisimple \cite{dipper-james1987}. For every $n$, $A$ is invertible at generic $q$. Consequently the [Jones–Markov](#thm:jones-markov-trace) linear system
$$\sum_{\lambda \vdash n} \chi_\lambda(w_\mu)\, y_\lambda \;=\; z^{\,n - \mathrm{len}(\mu)}, \qquad \mu \vdash n,$$
has exactly one solution $(y_\lambda)$, so $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi_\lambda$ has unique weights.

At $Q = 1$ the product is $\prod_\mu \prod_i \mu_i$, which is $|\det|$ of the character table of $S_n$ ($6$, $96$, $2880$ for $n = 3, 4, 5$).
