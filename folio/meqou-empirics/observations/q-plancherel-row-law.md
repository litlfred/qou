> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration](#meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration); here we record its empirical comparison reading.

Let $0 < q < 1$, let $\lambda = (\lambda_1 \geq \lambda_2 \geq \dots)$ be a random partition of $n$ with the law $\mathbb{M}_{n,q}$ of [the $q$-Plancherel measure](#prop:q-plancherel-identities), and write $\mathbb{E}$ and $\mathbb{P}$ for its mean and probability. Then for every $n$ and $N$

$$
  \mathbb{E} \sum_{i=1}^{N} \bigl(\lambda_i - n\,(1-q)\,q^{i-1}\bigr)^2 \;\leq\; \frac{4q}{1-q^2}\; n .
$$

Consequently, for every $i$ and every $t > 0$,

$$
  \mathbb{P}\bigl(\,|\lambda_i - n\,(1-q)\,q^{i-1}| \geq t\,\bigr) \;\leq\; \frac{4q\,n}{(1-q^2)\,t^2},
$$

so $\lambda_i / n \to (1-q)\,q^{i-1}$ in probability as $n \to \infty$.

For $q > 1$ the first bound holds under $\mathbb{M}_{n,q}$ for the columns $\lambda'_j$ in place of the rows, with $q^{-1}$ in place of $q$.

**Relation to the literature.** The limit is the law of large numbers of Féray and Méliot \cite[Theorem 1]{feray-meliot2012}, proved there with observables from the character theory of the symmetric groups and the Hecke algebras. The bound above adds a rate for all rows at once. The order $n$ is the right one: by their central limit theorem \cite[Theorem 2]{feray-meliot2012} the deviations $(\lambda_i - n(1-q)q^{i-1})/\sqrt{n}$ have Gaussian limits with variances $(1-q)q^{i-1} - (1-q)^2q^{2(i-1)}$, whose sum over $i$ is $2q/(1+q)$.
