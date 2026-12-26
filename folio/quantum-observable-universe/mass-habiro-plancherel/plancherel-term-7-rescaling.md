*Let $D$ be a finite set (the deep blocks), $w_\lambda > 0$ for $\lambda \in D$ (their Molien weights), $W = \sum_{\lambda\in D} w_\lambda$, and $P_\lambda \in \mathbb{R}$ for $\lambda \in D$ (the deep block values $\tau(e_\lambda x)$ of [the high-tower mass part](#def:deep-block-trace-mass)). For $\alpha \in \mathbb{R}$ say that the **residue identity** holds at $P$ if*

$$
  \log\Bigl|\sum_{\lambda\in D} P_\lambda\Bigr| \;=\; \alpha \sum_{\lambda\in D} w_\lambda \log|P_\lambda| .
$$

*Then:*

1. *(The constant is forced.) If the $P_\lambda$ and their sum are nonzero and the identity holds at $P$ and at $cP$ for one real $c$ with $|c| \neq 0, 1$, then $\alpha = 1/W$.*
2. *(Exact form.) If $\alpha W = 1$, the identity at $P$ is equivalent to $W\log|\sum_D P_\lambda| = \sum_D w_\lambda\log|P_\lambda|$: the logarithm of the deep trace equals the $w$-weighted mean of the logarithms of the deep block values.*
3. *(One-signed deep blocks.) If $D$ has two distinct elements and the $P_\lambda$ are all positive or all negative, then $\sum_D w_\lambda\log|P_\lambda| < W\log|\sum_D P_\lambda|$. Hence no $\alpha$ makes the identity hold at every rescaling $cP$, $c \neq 0$.*
4. *($n = 5$.) For the partitions of $5$ graded by $a(\lambda) = \sum_i\binom{\lambda_i}{2}$, the deep set $\{a(\lambda)\geq 4\}$ contains the two distinct partitions $(5)$ and $(4,1)$, so item 3 applies to every positive weight and every one-signed $P$ on it.*

With $D = \{\lambda \vdash n : a(\lambda)\geq 4\}$, $w_\lambda$ the Molien weight and $P_\lambda = \tau(e_\lambda x)$, the left side of the identity is $\mathfrak{m}^{\geq 4}_\tau(x)$ and the sum on the right is $\sum_{k\geq 4}\Phi_k$, so this is [the high-tower residue conjecture](#conj:plancherel-term-7-formulation) at one argument. Replacing $\mathcal{T}$ by $c\,\mathcal{T}$ multiplies every $P_\lambda$ by $c$, so a constant independent of $\mathcal{T}$ must be $\alpha = 1/W_{\geq 4}$, the inverse Molien mass of the deep strata. Item 3 then says that the conjecture fails at every argument whose deep block values have one sign, once there are two deep blocks; that is the case for every $n \geq 5$, since $(n)$ and $(n-1,1)$ are deep. At $x = 1$ the deep block values of the symmetrising trace are the Molien weights, $\tau(e_\lambda) = w_\lambda(q) > 0$ for $q > 1$; this step is not part of the formal statement, which leaves the $P_\lambda$ arbitrary, and rests on [the Molien-weight proposition](#prop:molien-weight-probability) (the Ocneanu weight at $z = 0$ is the Molien weight, and the Molien weights are positive for $q > 1$). So $x = 1$ (that is, $\mathcal{T} = \rho(\beta_\mathcal{K})^{-1}$, which exists because every braid image is a unit) is a counterexample at $n = 5$ for every knot. In particular, deep blocks with equal values of one sign ("flat" blocks) do not satisfy the identity: they give $\log(|D|\,c)$ on the left and $\log c$ on the right.

Item 3 does not use the grading: for any grading it applies as soon as two blocks are deep. With the row grading $\mathrm{height}(\lambda) - 1$ the first such $n$ is $6$, where $(1^6)$ and $(2,1^4)$ are deep.
