Let $R \neq 0$ be a commutative ring that contains $\mathbb{Q}$. Let $q \in R$ be a unit such that $q^2 + 1$ is a unit, and let $\mathrm{tr}_M$ be the [Markov trace](#meqou-foundations:thm:markov-trace-ring-level) on the algebras $H_n(R, q)$, with parameter
$$
  z = \frac{q^3}{q^2 + 1} .
$$

1. Let $\sigma_{i_1}, \dots, \sigma_{i_k}$ be $k$ distinct generators of $H_n(R, q)$. Then for every $n$ and in every order
$$
  \mathrm{tr}_M(\sigma_{i_1} \cdots \sigma_{i_k}) = z^k .
$$
2. In the formal power series over $R$,
$$
  \sum_{k \geq 0} z^k x^k = \frac{1}{1 - z x} .
$$
3. This series equals $1/(1 - x)$ exactly when $q^3 = q^2 + 1$.
4. This series never equals $1 - \mathrm{Li}_2^q(-x)$, where $\mathrm{Li}_2^q(x) = \sum_{k \geq 1} \frac{x^k}{k\,[k]_q}$ and the inverse of a non-unit is read as $0$.

**The prefactors.** The [cycle-type words](#prop:jones-markov-weights-unique) $w_\mu$ determine every trace on $H_n(R, q)$ when $q$ and the quantum integers up to $[n]_q$ are units. The word $w_\mu$ is a product of $k = n - \mathrm{len}(\mu)$ distinct generators, so its trace is $z^k$. It depends only on the length $k$, and not on the class $\mu$ or on $n$. Taking the whole trace of $w_\mu$ as the prefactor of depth $k$ therefore gives
$$
  \alpha_k = z^k \qquad (0 \leq k \leq n - 1).
$$
On $H_3$ these are the values $1, z, z^2$ on the three independent classes of the [explicit computation](#meqou-geometry-and-mass:prop:hecke-h3-explicit-stratum-prefactors). That computation also evaluates $\sigma_1 - \sigma_2$, a sum of commutators, with trace $0$. With this element in place of $w_\mu$ for $k = 1$ the coefficient of $x$ is $0$, and the two series in items 3 and 4 fail there as well. The word $w_\mu$ does not lie in one stratum of blocks, and $z^k$ is not the [trace of an element of the stratum of depth $k$](#meqou-geometry-and-mass:prop:hecke-stratum-ideal-markov-values) in general: for $n = 3$ and $k = 2$ every such trace is $0$.

**Example.** For $q = 1$ we have $z = \tfrac12$, and the series is $1/(1 - \tfrac12 x)$. The two other series both start with $1 + x$.
