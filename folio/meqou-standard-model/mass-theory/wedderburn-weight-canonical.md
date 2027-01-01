*The Bethe-Weizsäcker mass coefficient $\beta_\lambda = -\tfrac12 \tilde w_\lambda(q)$ and the trace-scaled weight $C_\lambda = \tfrac{h}{2}\tilde w_\lambda(q)$ are fixed scalar multiples of the $q$-deformed Wedderburn-block weight:*

$$
  \tilde w_\lambda(q)
  \;:=\;
  \frac{\dim_q(\lambda)^2}{[n]_q!}.
$$

*The quantum hook-length dimension $\dim_q(\lambda)$ is defined by the $q$-deformed Frame-Robinson-Thrall formula. This identity holds for all $\lambda$. No relation between the Markov coefficient $y_\lambda$ and $\tilde w_\lambda$ is asserted: the former "Wenzl-bridge reduction" $y_\lambda = \tilde w_\lambda(q)$ on the self-conjugate stratum is false there and was dropped (see below).*

With $h = q - q^{-1}$, the two weights satisfy the division-free cross-relation $\beta_\lambda h = -C_\lambda$. The Markov coefficient $y_\lambda$, given by Wenzl's hook-content closed form, is a distinct family on every stratum.

> **Failure of the Wenzl-bridge premise on the $\kappa_\lambda = 0$ stratum.** The identity $y_\lambda = \tilde w_\lambda$ for $\kappa_\lambda = \sum_x c(x) = 0$ fails at **every** such partition with $n \leq 6$ except the trivial one-cell $\lambda = (1)$:
>
> | $\lambda$ | $\kappa$ | $y_\lambda(q_0)$ | $\tilde w(q_0)$ |
> |---|---:|---:|---:|
> | $(1)$ | 0 | 1.00000000 | 1.00000000 |
> | $(2,1)$ | 0 | 0.24729789 | 0.66067377 |
> | $(2,2)$ | 0 | 0.06115624 | 0.16604895 |
> | $(3,1,1)$ | 0 | **0** | 0.29466896 |
> | $(3,2,1)$ | 0 | **0** | 0.35863564 |
>
> **The last two rows vanish by representation-theoretic exclusion.** The Markov parameter $z = q^3/(q^2+1)$ is the $\mathfrak{sl}_2$ point of the Ocneanu family ([Reconciliation of the Markov parameter $z$](../../meqou-geometry-and-mass/mass-endomorphism/markov-z-reconciliation.md)), so $y_\lambda = 0$ identically once $\lambda$ has more than two rows, such a $\lambda$ has a cell of content $-2$, whose Ocneanu numerator factor vanishes. Meanwhile $\tilde w_\lambda$ is a ratio of products of positive quantum integers, hence strictly positive for $q > 0$. The identity there asserts $0 = \text{positive}$, and no choice of parameter reconciles it. The other two rows exhibit exact numerical non-equality under six readings of $\dim_q(\lambda)^2/[n]_q!$ (symmetric vs unbalanced quantum integer, $q$-deformed vs ordinary dimension, squared vs unsquared), none of which matches.
>
> **What this does *not* invalidate.** The identity $y_\lambda = \tilde w_\lambda$ on self-conjugate partitions was only ever assumed, never proved, so no proved statement is made wrong by its falsity; results conditional on it were vacuous at the intended weights rather than false. The scalings $\beta_\lambda = -\tfrac12 \tilde w_\lambda$ and $C_\lambda = \tilde w_\lambda \cdot h/2$ stand as definitional, and the relation $\beta_\lambda h = -C_\lambda$ follows from them alone, without the identity. The off-stratum statement, that $y_\lambda$ and $\tilde w_\lambda$ are genuinely distinct families, is correct, and on this evidence correct on the stratum too.
>
> **Disposition: dropped as a hypothesis.** Accordingly, the weights $y_\lambda$ are retained as separate Markov data only, with no asserted relation to $\tilde w_\lambda$. The two definitional scalings and the relation $\beta_\lambda h = -C_\lambda$ are unchanged.

**Notation.** The weight written here is $\tilde w_\lambda$, distinct at $q \neq 1$ from both the Ocneanu/Markov family $y_\lambda$ and the $q$-Plancherel measure $\mathbb{M}_{n,q^2}$ ([notation collisions](../../meqou-annexes/notation/notation-collisions.md)).
