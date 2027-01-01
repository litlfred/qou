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

**Conjecture.** There are a topological space $\mathcal{K}_q$ (the $q$-deformed Kerov limit-shape space) and maps

$$
  \iota_n \colon \{\lambda \vdash n\}
    \;\longrightarrow\; \mathcal{K}_q,
  \qquad
  n \in \mathbb{N},
$$

such that the pushforwards $\mu_n^{(q)} := (\iota_n)_*\,\mathbb{M}_{n,q}$ satisfy:

1. *(Existence at $q = 1$.)* The sequence $\{\mu_n^{(1)}\}$ converges weakly to a measure $\mu_\infty^{(1)}$, as in the classical theory \cite{vershik-kerov1977-plancherel, vershik-kerov1977, biane1998}.
2. *(Asymptotics at generic $q$.)* For $q < 1$ the row lengths obey a law of large numbers, $\lambda_i/n \to (1-q)q^{i-1}$ in probability, and their fluctuations are asymptotically Gaussian at scale $\sqrt{n}$. This clause is established: the first part is [the law of large numbers for the rows](#meqou-geometry-and-mass:thm:q-plancherel-row-column-concentration), with mean square error at most $4qn/(1-q^2)$ summed over all rows, and the second is \cite[Theorem 2]{feray-meliot2012}. For $q > 1$ the same holds for the columns, with $q^{-1}$ in place of $q$.
3. *(Limit identification.)* For $q \neq 1$, $\{\mu_n^{(q)}\}$ converges weakly to a measure $\mu_\infty^{(q)}$, and $\mu_\infty^{(q)}$ is identified with a measure on $\pi_{\mathrm{GNS}}(H_\infty(q))$.

**At the aether.** The fake-degree weight at the aether parameter $q_0 > 1$ is $\mathbb{M}_{n,Q}$ with $Q = q_0^2 > 1$ ([the identities](#meqou-geometry-and-mass:prop:q-plancherel-measure-conjugation-identities), item 2). So the columns of $\lambda$, not the rows, have lengths of order $n$ there.

**Deformed precedents for clause 3, and what each would need (literature)**

Two published routes reach a limit-shape and fluctuation theorem for a deformed Plancherel measure. Neither covers $\mathbb{M}_{n,q}$, and neither has had its hypotheses checked for it.

*The Jack deformation.* Replacing symmetric-group characters by Jack characters with parameter $\alpha > 0$ ($\alpha = 1$ recovers the classical case) gives a deformed Plancherel measure whose bulk has a deterministic limit shape and Gaussian fluctuations \cite[§1.1--§1.2]{dolega-feray2014}, and the construction extends to a general measure $P^\chi$ attached to a family of characters on partitions \cite[§1.4--§1.7]{dolega-sniady2018}. The tool that makes the argument run is that the structure constants of Jack characters are polynomial in the deformation parameter \cite[§1.5, §4]{dolega-feray2014}. The Jack parameter is a different deformation from $q$, so this is a template, not a proof: a $q$-analogue along this route would first need a polynomiality or degree bound on the structure constants of the characters that define $\mathbb{M}_{n,q}$.

*Approximate factorization.* Biane proves concentration for any normalized positive-definite function $\psi$ on the symmetric group whose values on a permutation $\rho$ of length $l$ (the least number of transpositions with product $\rho$) are bounded by $c_l N^{-l/2}$ and approximately factorize on disjointly supported permutations: the induced measure on Young diagrams concentrates, and character values satisfy $|\chi^\lambda(\rho) - \psi(\rho)| \le K(\delta + N^{-1})^{1/4} N^{-l/2}$ \cite[Def. 1.3, Thms 1--2]{biane2000}. Here $N$ is the size of the symmetric group, written $q$ in the source; it is unrelated to the aether deformation parameter $q$. Using this route would require exhibiting $\mathbb{M}_{n,q}$ as the measure of such a $\psi$ and checking both bounds, which has not been done.

**What is still open**

**The transfer to $w_\lambda^{(n)}(q) = \dim_q^2/[n]_q!$ is unestablished.** It matters only for the comparison branch of the curvature-rank functionals $\Phi_k$: their weight is the Molien weight $f^\lambda q^{-\kappa_\lambda}\dim_q(\lambda)/[n]_q!$ of [the Molien-weight proposition](#meqou-standard-model:prop:molien-weight-probability), which is $\mathbb{M}_{n,q^2}$ itself, with the self-normalised $\dim_q^2/\sum_\mu \dim_q^2$ kept as a labelled comparison. The choice matters: the same computation ranks three different distinguished knots at $k = 3$ under three of the candidate families.

**Clause 3 remains conjectural**, isolating two open problems: $q$-deformed Kerov–Vershik convergence, and the operator-algebra realisation of the limit.
