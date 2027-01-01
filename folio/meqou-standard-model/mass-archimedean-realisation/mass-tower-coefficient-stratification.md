> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:stratified-functional-stratum-probe-isolation](#meqou-geometry-and-mass:prop:stratified-functional-stratum-probe-isolation); here we record its Standard Model reading.

Take the setting of the [curvature-rank mass](#prop:unified-curvature-rank-mass-formula): an $R$-algebra $A$ with orthogonal idempotents $e_\lambda$, $\lambda \in \Lambda$, a linear $\tau \colon A \to R$ with units $\tau(e_\lambda)$, an invertible $\rho(\beta_\mathcal{K}) \in A$, the block values $P_\lambda = \tau(e_\lambda \rho(\beta_\mathcal{K}) \mathcal{T})$, a depth function $\Lambda \to \{0, \dots, n-1\}$, weights $w_\lambda$, and a function $L$ with $L(1) = 0$. Let $\Lambda_k$ be the set of blocks of depth $k$, and put $W_k = \sum_{\lambda \in \Lambda_k} w_\lambda$. The mass is
$$
  \mathfrak{m}_{q, \mathcal{K}}(\mathcal{T}) = \sum_{k = 0}^{n-1} \alpha_k \sum_{\lambda \in \Lambda_k} w_\lambda L(P_\lambda) .
$$

1. *(Each coefficient is read off on its own stratum.) For every $k < n$ and $c \in R$ there is an element $\mathcal{T}_{k,c} \in A$ with block value $c$ on every block of $\Lambda_k$ and block value $1$ on every other block. For all weights and all coefficients*
$$
  \mathfrak{m}_{q, \mathcal{K}}(\mathcal{T}_{k,c}) = \alpha_k \, L(c) \, W_k .
$$
2. *(Every value occurs.) Suppose that for each $k < n$ an element $c_k \in R$ is given such that $L(c_k)\,W_k$ is a unit. Then for every sequence $(m_k)$ in $R$ there is exactly one sequence of coefficients $(\alpha_k)$ with $\mathfrak{m}_{q, \mathcal{K}}(\mathcal{T}_{k, c_k}) = m_k$ for all $k < n$.*

So $\alpha_k = \mathfrak{m}_{q, \mathcal{K}}(\mathcal{T}_{k,c_k}) / (L(c_k) W_k)$, and no block outside $\Lambda_k$ enters. The strata say which mass determines which coefficient. By item 2 they do not say what its value is: the values are part of the definition of the mass.

**Example.** Let $A = H_n(\mathbb{R}, q)$ with its block idempotents, $\lambda \vdash n$, and let $\mathrm{depth}(\lambda) = n - \lambda_1$ be the number of cells below the first row. Then $\Lambda_0 = \{(n)\}$, $\Lambda_1 = \{(n-1, 1)\}$ and $\Lambda_2 = \{(n-2, 2), (n-2, 1, 1)\}$ for $n \geq 4$, and no stratum with $k < n$ is empty. For $L(P) = \log\lvert P\rvert$, $c_k = \mathrm{e}$ and positive weights, $L(c_k) W_k = W_k > 0$, so both items apply. If the weights add up to $1$, as the [Plancherel weights](#prop:plancherel-weight-boundedness) do, then $W_k \leq 1$ and $\lvert \mathfrak{m}_{q,\mathcal{K}}(\mathcal{T}_{k,\mathrm{e}}) \rvert \leq \lvert \alpha_k \rvert$. The named terms of the mass tower and their strata are listed in a [table](#tbl:mass-tower-coefficient-stratification-table1-data).
