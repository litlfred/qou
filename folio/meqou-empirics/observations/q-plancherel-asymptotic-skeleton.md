Let $\mathbb{M}_{n,q}$ be [the $q$-Plancherel measure](#meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities) on the partitions of $n$,

$$
  \mathbb{M}_{n,q}(\lambda)
  \;=\; \frac{q^{n(\lambda)}\, f^\lambda}
             {\prod_{\square \in \lambda} \{h(\square)\}_q},
  \qquad
  \{k\}_q \;=\; \frac{q^k - 1}{q - 1},
  \quad
  n(\lambda) \;=\; \sum_i (i-1)\lambda_i ,
$$

with $f^\lambda$ the number of standard Young tableaux and $h(\square)$ the hook lengths. Here $n(\lambda)$ is Macdonald's partition statistic; the size of $\lambda$ is always the bare $n$.

Let $\mathbb{R}^{\mathbb{N}}$ be the product space of real sequences. Send a partition $\lambda$ of $n$ to the sequence of its rescaled rows $(\lambda_1/n, \lambda_2/n, \dots)$, or to the sequence of its rescaled columns $(\lambda'_1/n, \lambda'_2/n, \dots)$.

**Theorem.** *Let $\lambda$ have law $\mathbb{M}_{n,q}$.*

1. *If $0 < q < 1$, the law of the rescaled rows converges weakly, as $n \to \infty$, to the point mass at $\bigl((1-q)q^{i-1}\bigr)_{i \ge 1}$.*
2. *If $q > 1$, the law of the rescaled columns converges weakly to the point mass at $\bigl((1-q^{-1})q^{-(i-1)}\bigr)_{i \ge 1}$.*

So for $q \neq 1$ the limit shape is not random: it is one geometric sequence, whose terms add up to $1$. The theorem is the statement for the whole sequence that goes with [the law of large numbers for each row](#meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration). The fluctuations around the limit are Gaussian at scale $\sqrt n$ \cite[Theorem 2]{feray-meliot2012}.

**At $q = 1$** the rows and columns are of order $\sqrt n$, not $n$, and the limit shape is the curve of Vershik–Kerov and Logan–Shepp \cite{vershik-kerov1977-plancherel, vershik-kerov1977, biane1998}. The theorem does not cover that case. Two other deformations of the classical measure also have a limit shape at scale $\sqrt n$: the Jack deformation \cite{dolega-feray2014, dolega-sniady2018} and the measures of approximately factorizing characters \cite{biane2000}. Neither is $\mathbb{M}_{n,q}$.

**At the aether.** The fake-degree weight at the aether parameter $q_0 > 1$ is $\mathbb{M}_{n,Q}$ with $Q = q_0^2 > 1$ ([the identities](#meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities), item 2). So the columns of $\lambda$, not the rows, have lengths of order $n$ there.

**Another weight.** The theorem says nothing about the self-normalised weight $\dim_q(\lambda)^2/\sum_\mu \dim_q(\mu)^2$, which is a different measure. The curvature-rank functionals $\Phi_k$ use the Molien weight $f^\lambda q^{-\kappa_\lambda}\dim_q(\lambda)/[n]_q!$ of [the Molien-weight proposition](#meqou-standard-model:prop:molien-weight-probability), which is $\mathbb{M}_{n,q^2}$ itself.
