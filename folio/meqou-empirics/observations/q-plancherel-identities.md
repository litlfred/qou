> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities](#meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities); here we record its empirical comparison reading.

For a partition $\lambda$ of $n$ let $f^\lambda$ be the number of standard Young tableaux of shape $\lambda$, $h(\square)$ the hook lengths, $c(\square) = j - i$ the content of the box in row $i$ and column $j$, $\lambda'$ the conjugate partition,

$$
  n(\lambda) = \sum_i (i-1)\lambda_i , \qquad \kappa_\lambda = \sum_{\square \in \lambda} c(\square),
$$

and let $\{k\}_q = 1 + q + \dots + q^{k-1}$ and $[k]_q = q^{k-1} + q^{k-3} + \dots + q^{1-k}$. Let $R$ be a commutative ring and $q$ a unit of $R$. Where every $\{k\}_q$ with $k \geq 1$ is a unit, the $q$-Plancherel measure is

$$
  \mathbb{M}_{n,q}(\lambda) = \frac{q^{n(\lambda)}\, f^\lambda}{\prod_{\square \in \lambda} \{h(\square)\}_q} .
$$

1. **Conjugation.** If every $\{k\}_q$ is a unit, then $\mathbb{M}_{n,q^{-1}}(\lambda') = \mathbb{M}_{n,q}(\lambda)$.
2. **Fake-degree form.** If every $\{k\}_{q^2}$ is a unit, then
$$
  [n]_q!\; \mathbb{M}_{n,q^2}(\lambda) = f^\lambda\, q^{-\kappa_\lambda}\, \dim_q(\lambda),
  \qquad \dim_q(\lambda) = \frac{[n]_q!}{\prod_{\square \in \lambda} [h(\square)]_q} .
$$
3. **Total mass.** If every $\{k\}_q$ is a unit, then $\sum_{\lambda \vdash n} \mathbb{M}_{n,q}(\lambda) = 1$.

So the Molien weight of [the Molien-weight proposition](#meqou-standard-model:prop:molien-weight-probability) is the $q$-Plancherel measure at $q^2$.
