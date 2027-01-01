> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:orthogonal-idempotent-stratified-functional](#meqou-foundations:prop:orthogonal-idempotent-stratified-functional); here we record its Standard Model reading.

Let $R$ be a commutative ring and $A$ an $R$-algebra with orthogonal idempotents $e_\lambda$, $\lambda \in \Lambda$, for a finite set $\Lambda$, and let $\tau \colon A \to R$ be linear with every $\tau(e_\lambda)$ a unit. The case in view is $A = H_n(R, q)$ with its block idempotents, $\lambda \vdash n$. Let $x = \rho(\beta_\mathcal{K}) \cdot \mathcal{T}$ with a braid $\beta_\mathcal{K}$ and $\mathcal{T} \in A$, and write $P_\lambda = \tau(e_\lambda x)$ for the *block values*, also written $\int_{A_\lambda} \rho(\beta_\mathcal{K}) \cdot \mathcal{T}$.

Fix a grading $\mathrm{depth} \colon \Lambda \to \{0, \dots, n-1\}$, weights $w_\lambda \in R$, coefficients $\alpha_k \in R$ and a function $L \colon R \to R$ with $L(1) = 0$; over $\mathbb{R}$ one takes $L(P) = \log|P|$. The **:defterm[curvature-rank mass]{#curvature-rank-mass}** is

$$
  \mathfrak{m}_{q,\mathcal{K}}(\mathcal{T})
  \;=\; \sum_{k = 0}^{n - 1} \alpha_k \cdot \mathfrak{m}^{(k)}_{q,\mathcal{K}}(\mathcal{T}),
  \qquad
  \mathfrak{m}^{(k)}_{q,\mathcal{K}}(\mathcal{T})
  \;=\; \sum_{\mathrm{depth}(\lambda) = k} w_\lambda \cdot L(P_\lambda).
$$

1. *(It is not the trace.) For every braid $\beta_\mathcal{K}$ there is a $\mathcal{T}$ with $\sum_\lambda P_\lambda = \lvert\Lambda\rvert$ and $\mathfrak{m}_{q,\mathcal{K}}(\mathcal{T}) = 0$ for every choice of depth, weights and coefficients.*
2. *(It fixes its coefficients.) Suppose that two sequences $\alpha$ and $\alpha'$ give the same curvature-rank mass for every $\mathcal{T}$, with the same depth and weights. Then $\alpha_k = \alpha'_k$ for each $k$ whose stratum contains a $\lambda$ such that $w_\lambda L(c)$ is not a zero divisor for some $c \in R$.*

If the $e_\lambda$ sum to $1$, then $\sum_\lambda P_\lambda = \tau(x)$. Over $\mathbb{R}$ with at least two blocks, item 1 then gives an $x$ with $\tau(x) = \lvert\Lambda\rvert \geq 2$, while the curvature-rank mass is $0$. So neither $\lvert\tau(x)\rvert$ nor $\log\lvert\tau(x)\rvert$ is a sum of this form, for any depth function and any coefficients. The curvature-rank mass is a second quantity, and its depth function and coefficients are part of its definition. They cannot be derived from the trace.
