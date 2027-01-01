**Conditional on [exponential decay of the archimedean brane-tower truncation remainder](#meqou-standard-model:conj:archimedean-remainder-exponential-decay).** **Categorical-chain convergence: per-knot finite truncation + inter-knot linking-number locality.**

The categorical-derivation precision ladder $\mathfrak{Q}_\beta^{\text{cat}}$ is formally an **infinite product** in the :refterm[Habiro ring]{#habiro-ring} (cyclotomic-Pochhammer completion of $\mathbb{Z}[q]$). For any **single isolated knot**, this product reduces to a **finite truncation** at sub-CODATA \cite{codata2022} precision through two convergence mechanisms.

**Mechanism 1: Per-knot c(K) brane-tower bound**

Under the hypothesis named in the opening banner, the truncation residual at depth $N$ satisfies:

$$
  \lvert R_N \rvert \;\le\; \frac{\hbar_q^{2(N+1)}}{1 - \hbar_q^2},
$$

where $\hbar_q = (q-1)/q$. At the aether $q_0 \approx 1.110$, $\hbar_q^2 \approx 9.8 \times 10^{-3}$, meaning each new rung tightens the prediction by approximately $100\times$ (see [Table](#tbl:categorical-chain-convergence-mechanisms-table-data)).

The truncation depth this bound yields for a $\beta$-decay at $1\,\mathrm{ppb}$ is [evaluated in Volume II](#meqou-standard-model:rem:categorical-chain-convergence-mechanisms-neutron-truncation).

**Mechanism 2: Inter-knot locality**

For the **full base-space sum** over all atomic knots, split knot pairs contribute no cross terms. If $K_1 \sqcup K_2$ is a split pair, presented by braid words $\alpha$ and $\beta$ on disjoint blocks of strands separated by an unused generator, the split form of the [recursive reducer](#prop:markov-trace-recursive-reducer) gives the factorisation of the trace of $\alpha \otimes \beta$

$$
  \mathrm{tr}_M(K_1 \sqcup K_2) \;=\; \mathrm{tr}_M(K_1) \cdot \mathrm{tr}_M(K_2) \quad (\text{split pair}).
$$

Linking number zero is not enough: the Whitehead link has $\mathrm{lk} = 0$ and is not split, and its trace does not factorise. For split pairs the categorical-chain contributions are additive in $\log \mathfrak{Q}_\beta^{\text{cat}}$:

$$
  \log \mathfrak{Q}_\beta^{\text{cat,full}}(K_1 \sqcup K_2)
   \;=\;
   \log \mathfrak{Q}_\beta^{\text{cat}}(K_1)
   \;+\;
   \log \mathfrak{Q}_\beta^{\text{cat}}(K_2)
   .
$$

Cross-coupling correction terms enter only for pairs that are not split.

**Combined picture**

For a dense aether with numerous atomic-knot configurations, the full prediction factorises:

$$
\boxed{
  \mathfrak{Q}_\beta^{\text{cat,full}}
   \;=\;
   \prod_{\text{linked clusters } C}
     \biggl[\prod_{K \in C} \mathfrak{Q}_\beta^{\text{cat}}(K)\biggr]
   \;\cdot\;
   \prod_{\substack{(K_i, K_j) \\ \text{not split}}}
     (\text{cross-coupling factor}_{ij}).
}
$$

Here a linked cluster is a component of the relation "not split". The inner product (per linked cluster) is finite via Mechanism 1, while the outer product is finite when most pairs are split.

**Mechanism in the QOU framework**

This constitutes the categorical analog of asymptotic freedom:
- At high aether density (small $\hbar_q$), the per-knot tower truncates sharply.
- At wide spatial dilution (most $K_i, K_j$ pairs split), the inter-knot coupling vanishes.

Both limits converge a formally-infinite Habiro-ring element to a finite-precision real-valued prediction.

**Pre-archimedean home**

In the Habiro ring $\widehat{\mathbb{Z}[q]}$:
- Each $F_k = 1 + c_k \cdot b^k \cdot \hbar_q^{2k}$ constructs a Pochhammer-graded element at depth $k$.
- The infinite product $\prod_k F_k$ exists formally within the inverse limit $\varprojlim \mathbb{Z}[q]/((q;q)_n)$.
- Per-knot evaluation projects to a Habiro residue at the aether $q_0$, rendered finite by inter-knot locality.
- The archimedean realisation provides the numerical $\mathfrak{Q}_\beta^{\text{cat}}$.
