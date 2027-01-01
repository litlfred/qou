The whole proposition rests on one computation: the $q$-integers that enter the definition of $p_q$ are $[1]_q$ and $[-1]_q$, and these are just $1$ and $-1$. So $p_q(\beta)$ is the exponent sum of the braid word, a group homomorphism $B_n \to \mathbb{Z}$, and each of the four properties is a property of that homomorphism.

*The $q$-integers at $\pm 1$.* By the definition of the $q$-integer ([$q$-momentum](#def:q-momentum)), for $q \neq \pm 1$,

$$
  [1]_q = \frac{q - q^{-1}}{q - q^{-1}} = 1,
  \qquad
  [-1]_q = \frac{q^{-1} - q}{q - q^{-1}} = -1 .
$$

Hence, for a word $\sigma_{i_1}^{\epsilon_1} \cdots \sigma_{i_k}^{\epsilon_k}$, $p_q = \sum_j [\epsilon_j]_q = \sum_j \epsilon_j$, the exponent sum, whatever the admissible value of $q$.

*The exponent sum is a homomorphism.* Assigning $\sigma_i^{\pm 1} \mapsto \pm 1$ respects every defining relation of $B_n$: the braid relation $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$ has exponent sum $3$ on both sides, far commutativity $\sigma_i \sigma_j = \sigma_j \sigma_i$ has $2$ on both sides, and cancelling $\sigma_i \sigma_i^{-1}$ removes a $+1$ and a $-1$. So it defines a homomorphism $B_n \to \mathbb{Z}$, the abelianisation of $B_n$, and its value does not depend on which word represents the braid. In particular it agrees with its value on the canonical representative used to define $p_q$.

*Item 1.* Concatenating two words concatenates their lists of exponents, and the sum of the joined list is the sum of the two sums; so $p_q(\beta_1 \beta_2) = p_q(\beta_1) + p_q(\beta_2)$.

*Item 2.* Conjugation changes the word but not the exponent sum: by item 1, $p_q(\alpha \beta \alpha^{-1}) = p_q(\alpha) + p_q(\beta) + p_q(\alpha^{-1}) = p_q(\beta)$, because $p_q(\alpha^{-1}) = -p_q(\alpha)$ for a homomorphism into $\mathbb{Z}$. So $p_q$ is unchanged by the first Markov move.

*Item 3.* Stabilisation appends one letter, $\beta \mapsto \beta\sigma_n^{\pm 1}$ in $B_{n+1}$. The inclusion $B_n \subset B_{n+1}$ does not change the exponent sum of $\beta$, so by item 1 the move adds $p_q(\sigma_n^{\pm 1}) = [\pm 1]_q = \pm [1]_q = \pm 1$.

*Item 4.* The mirror replaces every exponent $\epsilon_j$ by $-\epsilon_j$. The $q$-integer is odd in its argument, $[-\epsilon]_q = -[\epsilon]_q$, because swapping $\epsilon$ and $-\epsilon$ swaps the two terms of the numerator; and it is symmetric in $q$, $[\epsilon]_{q^{-1}} = [\epsilon]_q$, because replacing $q$ by $q^{-1}$ changes the sign of both numerator and denominator. Therefore

$$
  p_q(\beta^{\sigma}) = \sum_j [-\epsilon_j]_q = -\sum_j [\epsilon_j]_{q^{-1}} = -p_{q^{-1}}(\beta).
$$

Since $p_{q^{-1}}(\beta) = p_q(\beta)$ by the same symmetry, the mirror also gives $p_q(\beta^{\sigma}) = -p_q(\beta)$ at every admissible $q$. $\square$
