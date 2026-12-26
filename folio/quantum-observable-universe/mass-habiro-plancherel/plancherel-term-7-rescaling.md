*Let $D$ be a finite set (the deep blocks), $w_\lambda > 0$ for $\lambda \in D$ (their Molien weights), $W = \sum_{\lambda\in D} w_\lambda$, and $P_\lambda \in \mathbb{R}$ for $\lambda \in D$ (the deep block values $\tau(e_\lambda x)$ of [the high-tower mass part](#def:deep-block-trace-mass)). For $\alpha \in \mathbb{R}$ say that the **residue identity** holds at $P$ if*

$$
  \log\Bigl|\sum_{\lambda\in D} P_\lambda\Bigr| \;=\; \alpha \sum_{\lambda\in D} w_\lambda \log|P_\lambda| .
$$

*Then:*

1. *(The constant is forced.) If the $P_\lambda$ and their sum are nonzero and the identity holds at $P$ and at $cP$ for one real $c$ with $|c| \neq 0, 1$, then $\alpha = 1/W$.*
2. *(Exact form.) If $\alpha W = 1$, the identity at $P$ is equivalent to $W\log|\sum_D P_\lambda| = \sum_D w_\lambda\log|P_\lambda|$: the logarithm of the deep trace equals the $w$-weighted mean of the logarithms of the deep block values.*
3. *(One-signed deep blocks.) If $D$ has two distinct elements and the $P_\lambda$ are all positive or all negative, then $\sum_D w_\lambda\log|P_\lambda| < W\log|\sum_D P_\lambda|$. Hence no $\alpha$ makes the identity hold at every rescaling $cP$, $c \neq 0$.*
4. *($n = 5$.) For the partitions of $5$ graded by $a(\lambda) = \sum_i\binom{\lambda_i}{2}$, the deep set $\{a(\lambda)\geq 4\}$ contains the two distinct partitions $(5)$ and $(4,1)$, so item 3 applies to every positive weight and every one-signed $P$ on it.*

**Remark (the high-tower residue identity is false for $n \geq 5$).** For a knot $\mathcal{K}$, an element $\mathcal{T} \in H_n(q)$ and $x = \rho(\beta_\mathcal{K})\mathcal{T}$, take $D = \{\lambda \vdash n : a(\lambda)\geq 4\}$, $w_\lambda$ the Molien weight, $P_\lambda = \tau(e_\lambda x)$ the deep block values, and the residue functionals $\Phi_k(\mathcal{K},\mathcal{T}) = \sum_{a(\lambda) = k} w_\lambda\log|P_\lambda|$ of [the Molien-weight proposition](#prop:molien-weight-probability), graded by $a(\lambda)$. The *high-tower residue identity* is the claim that there is a constant $\alpha$, independent of $\mathcal{K}$ and $\mathcal{T}$, such that

$$
  \mathfrak{m}^{\geq 4}_\tau(x) \;=\; \alpha \sum_{k \geq 4}\Phi_k(\mathcal{K}, \mathcal{T})
$$

for every $x$ whose deep block values and deep trace $\tau(E_{\geq 4}x)$ are nonzero. Its left side is $\log|\sum_D P_\lambda|$ and its right side is $\alpha\sum_D w_\lambda\log|P_\lambda|$, so at each $x$ it is the residue identity above at $P$. Replacing $\mathcal{T}$ by $c\,\mathcal{T}$ multiplies every $P_\lambda$ by $c$, so by item 1 the constant can only be $\alpha = 1/W_{\geq 4}$, the inverse Molien mass of the deep strata, and by item 2 the identity then says that the logarithm of the deep trace is the $w$-weighted mean of the logarithms of the deep block values. Item 3 says that this fails at every argument whose deep block values have one sign, once two blocks are deep; that is the case for every $n \geq 5$, since $(n)$ and $(n-1,1)$ are deep. At $x = 1$ the deep block values of the symmetrising trace are the Molien weights, $\tau(e_\lambda) = w_\lambda(q) > 0$ for $q > 1$; this step is not part of the formal statement, which leaves the $P_\lambda$ arbitrary, and rests on two results on main: the identification of the symmetrising (Ocneanu $z = 0$) trace weight with the Molien weight (Lean `QOU.SchurWeyl.ocneanuWeight_zero_eq_molienWeight`, with $\chi_\lambda(e_\lambda) = f^\lambda$ and the balanced form of the Molien weight), which gives $\tau(e_\lambda) = w_\lambda$, and [the Molien-weight proposition](#prop:molien-weight-probability), which gives $w_\lambda > 0$ for $q > 1$. So $x = 1$ (that is, $\mathcal{T} = \rho(\beta_\mathcal{K})^{-1}$, which exists because every braid image is a unit) is a counterexample for every $n \geq 5$ and every knot, and the identity would there read $\log W_{\geq 4} = W_{\geq 4}^{-1}\sum_{a(\lambda)\geq 4} w_\lambda\log w_\lambda$. In particular, deep blocks with equal values of one sign ("flat" blocks) do not satisfy the identity: they give $\log(|D|\,c)$ on the left and $\log c$ on the right. At $n = 4$ the only deep block is $(4)$, and the identity holds trivially with $\alpha = 1/W_{\geq 4}$.

Item 3 does not use the grading: for any grading it applies as soon as two blocks are deep. With the row grading $\mathrm{height}(\lambda) - 1$ the first such $n$ is $6$, where $(1^6)$ and $(2,1^4)$ are deep.
