Let $R$ be a commutative ring, $A$ a ring and $\Lambda$ a finite set. Let $\tau \colon A \to R$, and for each $\lambda \in \Lambda$ let $y_\lambda \in R$, $\chi_\lambda \colon A \to R$ and $d_\lambda \in \mathbb{N}$, with
$$
  \tau(x) = \sum_{\lambda} y_\lambda\,\chi_\lambda(x), \qquad \chi_\lambda(1) = d_\lambda, \qquad \tau(1) = 1 .
$$
Put $m_\lambda = y_\lambda\,d_\lambda$, the *mass* of the block $\lambda$.

1. $\sum_\lambda m_\lambda = 1$.
2. If every $d_\lambda$ is a unit in $R$, then $\tau(x) = \sum_\lambda m_\lambda\,\chi_\lambda(x)\,d_\lambda^{-1}$ for every $x$.
3. If $\chi_\lambda(a) = \chi_\lambda(b)$ for every $\lambda$, then $\tau(a) = \tau(b)$. So $\tau(a) \ne \tau(b)$ forces a block on which the characters of $a$ and $b$ differ.
4. Let $E \colon \Lambda \to \mathbb{N}$ rank the blocks, and let $\ell_E(x)$ be the largest $E(\lambda)$ over the blocks with $\chi_\lambda(x) \ne 0$ (and $0$ if there are none). If every $d_\lambda$ is nonzero in $R$, then $\ell_E(1) = \max_\lambda E(\lambda)$, and $\ell_E(x) \le \ell_E(1)$ for every $x$.
5. If $R$ is linearly ordered and every $y_\lambda \ge 0$, then every $m_\lambda \ge 0$, and, for $M \in R$, $\chi_\lambda(x) \le M\,d_\lambda$ for all $\lambda$ implies $\tau(x) \le M$.

These are the data of a Markov trace expanded in irreducible characters, as in [the Frobenius selection of the Markov trace](#prop:markov-trace-frobenius-selection), and nothing about linearity of the $\chi_\lambda$ is used. Axiom M1, $\tau(1) = 1$, read through the expansion, is exactly the statement that the block masses sum to $1$; it needs no further hypothesis. With nonnegative weights the masses form a probability vector and $\tau$ is an average of the normalised characters $\chi_\lambda / d_\lambda$ (when the $d_\lambda$ are units, part 2), which is what part 5 bounds. Part 4 says that a level which ranks blocks and takes the most expensive block in the character support places the unit at the top of the ranking, not at the bottom. Nonnegativity of the weights is a hypothesis here and is not derived.
