**Why a chain reduces to a row vector.** In the Hecke algebra $\sigma^2 = h\sigma + 1$, so a product of factors at one generator never leaves the span of $1$ and $\sigma$. Multiplying $a\sigma + b$ on the right by one crossing factor $c\sigma + d$ gives

$$
  (a\sigma + b)(c\sigma + d) = ac\,\sigma^2 + (ad + bc)\,\sigma + bd
  = \bigl(a(ch + d) + bc\bigr)\,\sigma + (ac + bd),
$$

which is the row vector $(a, b)$ times the matrix $T = \begin{pmatrix} ch + d & c \\ c & d \end{pmatrix}$. The chain $X_i$ starts from the empty product $1 = 0\cdot\sigma_i + 1$, the row vector $(0, 1)$. After its $k_i$ crossings it is $(0, 1)\,M_i$, the second row of $M_i$; so $a_i = (M_i)_{21}$ and $b_i = (M_i)_{22}$. The [factorization theorem](#thm:markov-trace-factorization) then gives $\mathrm{tr}_{\mathrm{Markov}}(\mathcal{N}) = \prod_i (z a_i + b_i)$. The readout is the second row, not the first column. Each $T_j$ is symmetric and the factors at one generator commute, so the first column $\bigl((M_i)_{11}, (M_i)_{21}\bigr)$ is the readout that starts from $(1, 0)$, that is, of the chain $\sigma_i X_i$, with one crossing too many.

**Why the bounds hold.** The entries of $T_j$ contain $q^{-1}$ through $h$. Multiplying $T_j$ by $q$ clears it: with $d_j = -e_j h$ ($e_j = 0, 1, \tfrac12$),

$$
  q\,T_j = \begin{pmatrix} (1 - e_j)(q^2 - 1) & q \\ q & -e_j (q^2 - 1) \end{pmatrix},
$$

a matrix of polynomials of degree at most $2$. Each row-vector step multiplies by one such matrix, so it raises the degree by at most $2$; after $k_i$ steps the scaled coefficients $q^{k_i} a_i$ and $q^{k_i} b_i$ are polynomials of degree at most $2k_i$. Scaling all $k_i$ matrices by $q$ scales the row vector by $q^{k_i}$, so nothing else changes. Now

$$
  q^{k_i}(q^2 + 1)\,\hat{V}_i = q^3\,(q^{k_i} a_i) + (q^2 + 1)\,(q^{k_i} b_i),
$$

a polynomial of degree at most $2k_i + 3$. So $\hat{V}_i$ is that polynomial divided by $q^{k_i}(q^2+1)$, and its numerator, as a Laurent polynomial, has span at most $2k_i + 3$. Multiplying the $A - 1$ factors multiplies the numerators, adds their spans, and multiplies the denominators. Up to the unit $q^{\sum k_i}$ the denominator is $(q^2+1)^{A-1}$, and the span is at most

$$
  \sum_{i=0}^{A-2} (2k_i + 3) = 2\binom{A}{2} + 3(A-1) = (A-1)(A+3).
$$

**The count.** Generator $\sigma_i$ takes $k_i = A - i - 1$ transfer-matrix steps, one for each $j > i$, so the total is $\sum_i k_i = 1 + 2 + \cdots + (A-1) = \binom{A}{2}$, one per nucleon pair. The product stays in factored form throughout.

**Lean.** The sibling `SkeinTransfer` proves these steps over any commutative ring: `chain_mul_crossing` and `chain_readout` (the chain is $a\sigma + b$ with $(a,b)$ the row-vector readout, in any algebra with $\sigma^2 = h\sigma + 1$), `readout_scale` (scaling the matrices by $q$ scales the readout by $q^{k}$), `crossingEntries_deg2` (the scaled entries of the three crossing types have degree at most $2$), and `skein_transfer_matrix_product` (the product of the numerators has degree at most $(A-1)(A+3)$, and $\sum_i k_i = \binom{A}{2}$). The trace factorization itself is the [factorization theorem](#thm:markov-trace-factorization). $\square$
