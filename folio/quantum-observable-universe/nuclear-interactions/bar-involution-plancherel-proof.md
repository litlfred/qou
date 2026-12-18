**(1)** Write $u = q$ and $v = q^{-1}$, so $[k]_q = \sum_{i<k} u^{i} v^{k-1-i}$. Reindexing the sum by $i \mapsto k-1-i$ shows that it is symmetric in $u$ and $v$. The bar involution exchanges $u$ and $v$, so it fixes every $[k]_q$, and therefore fixes the products $[n]_q!$ and $H_\lambda(q)$. The identity $(u - v)[k]_q = u^k - v^k$ is the two-variable geometric sum; it identifies $[k]_q$ with the familiar $(q^k - q^{-k})/(q - q^{-1})$ whenever $q - q^{-1}$ is invertible.

**(2)** Transposition $(i,j) \mapsto (j,i)$ is a bijection from the cells of $\lambda$ to the cells of $\lambda^T$. It exchanges the arm and the leg of each cell, so it preserves the hook length $h(x) = a(x) + l(x) + 1$. Hence $|\lambda^T| = |\lambda|$, and the hook products agree factor by factor.

**The weight.** When $H_\lambda(q)$ is invertible, $w_\lambda(q)$ is the quotient of two quantities that are each bar invariant and transpose invariant by (1) and (2), so it is too. $\square$

**Lean.** `QOU.SchurWeyl.PlancherelWeightBar` works over any commutative ring with the pair $u, v$. `qInt_mul_sub` is the geometric-sum identity, `qInt_swap` the reindexing, and `bar_qFact_hookProd` is (1). `hookProd_transpose` reindexes the hook product along the swap bijection using Mathlib's `hookLength_transpose`, `card_cells_transpose` gives the size, and `transpose_qFact_hookProd` is (2). `bar_involution_plancherel` states (1) and (2) together.

**Worked example: $n = 3$.** The hook multisets are $\{3,2,1\}$ for $(3)$ and $(1^3)$, and $\{3,1,1\}$ for the self-conjugate $(2,1)$. Hence $w_{(3)} = w_{(1^3)} = 1/([2]_q[3]_q)$ and $w_{(2,1)} = [2]_q/[3]_q$, each visibly bar-invariant.
