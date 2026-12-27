*Let $A = H_n(q)$ with the block idempotents $e_\lambda$, the GB-depth $a(\lambda) = \sum_i \binom{\lambda_i}{2}$ and the depth idempotents $E_k = \sum_{a(\lambda) = k} e_\lambda$ of [the cell-depth truncation](#prop:cell-depth-truncation), and let $\tau$ be the symmetrising trace, $\tau(T_w) = \delta_{w,1}$. For a knot $\mathcal{K}$ presented as the closure of a braid $\beta_\mathcal{K} \in B_n$, an element $\mathcal{T} \in A$ and $x = \rho(\beta_\mathcal{K})\cdot\mathcal{T}$, put*

$$
  E_{\geq 4} \;:=\; \sum_{k \geq 4} E_k \;=\; \sum_{a(\lambda) \geq 4} e_\lambda,
  \qquad
  \mathfrak{m}^{\geq 4}_\tau(x) \;:=\; \log\bigl|\tau(E_{\geq 4}\,x)\bigr|,
$$

*defined whenever $\tau(E_{\geq 4}x) \neq 0$. One calls $\mathfrak{m}^{\geq 4}_\tau(x)$ the **high-tower mass part** of $x$, the blocks with $a(\lambda) \geq 4$ the **deep blocks**, and $P_\lambda(x) := \tau(e_\lambda x)$, $a(\lambda) \geq 4$, the **deep block values**.*

The ring-valued quantity $\tau(E_{\geq 4}x)$ carries all the algebra; the logarithm is the only archimedean step. Three facts about it hold over any commutative ring. It is the sum of the deep block values, $\tau(E_{\geq 4}x) = \sum_{a(\lambda)\geq 4} P_\lambda(x)$, and by [the cell-depth truncation](#prop:cell-depth-truncation) each $P_\lambda(x) = y_\lambda\,\chi_\lambda(x)$ is the block character times a scalar $y_\lambda$ that depends on $\tau$ and $\lambda$ only. It is also the sum of the depth parts, $\tau(E_{\geq 4}x) = \sum_{k \geq 4}\tau(E_k x)$, which is how the strata of the residue functional $\Phi_k$ are read. And it is linear: $\tau(E_{\geq 4}(c\,x)) = c\,\tau(E_{\geq 4}x)$, so replacing $\mathcal{T}$ by $c\,\mathcal{T}$ shifts $\mathfrak{m}^{\geq 4}_\tau$ by $\log|c|$.

For the symmetrising trace the scalars are the Molien weights: $\tau(e_\lambda) = y_\lambda f^\lambda = w_\lambda(q)$, since the symmetrising trace is the Ocneanu trace at $z = 0$, whose block weight is the Molien weight (Lean `QOU.SchurWeyl.ocneanuWeight_zero_eq_molienWeight`, with $\chi_\lambda(e_\lambda) = f^\lambda$ and the balanced form of the Molien weight); by [the Molien-weight proposition](#prop:molien-weight-probability) these weights are positive for $q > 1$. So at $x = 1$ the deep block values are the deep Molien weights, and $\tau(E_{\geq 4}) = W_{\geq 4}$ is the Molien mass of the deep strata.

The grading is $a(\lambda)$, the one of the cell-depth idempotents, and the same grading is used for $\Phi_k$ in the high-tower residue identity of [the rescaling proposition](#prop:plancherel-term-7-rescaling): the identity compares $\tau(E_{\geq 4}x)$ with the strata of $\Phi_k$, so both sides must be cut by one grading. At $n \leq 3$ no partition has $a(\lambda) \geq 4$ and $E_{\geq 4} = 0$; at $n = 4$ the only deep block is $(4)$; at $n = 5$ the deep blocks are $(5)$, $(4,1)$ and $(3,2)$, with $a = 10, 6, 4$.
