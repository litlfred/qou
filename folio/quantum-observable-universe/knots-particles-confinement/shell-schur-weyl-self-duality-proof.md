The automorphism $\#$ replaces each generator by the other root of its own quadratic: $\sigma_i$ and $h - \sigma_i$ have sum $h$, so they are the two roots of $t^2 = h t + 1$. Every Hecke relation is therefore preserved, and doing it twice gives back $\sigma_i$. Since $\#$ swaps the blocks $\lambda$ and $\lambda^*$, a combination of block idempotents is fixed exactly when its coefficients agree on swapped blocks.

**1. $\#$ is a well-defined involutive automorphism.** Put $\tau_i = h - \sigma_i$. From $\sigma_i^2 = h\sigma_i + 1$,

$$
  \tau_i^2 \;=\; h^2 - 2h\sigma_i + \sigma_i^2 \;=\; h(h - \sigma_i) + 1 \;=\; h\,\tau_i + 1,
$$

so $\tau_i$ satisfies the Hecke quadratic. For adjacent $i, j$, expanding gives

$$
  \tau_i\tau_j\tau_i - \tau_j\tau_i\tau_j
  \;=\; h^2(\sigma_j - \sigma_i) + h(\sigma_i^2 - \sigma_j^2) - (\sigma_i\sigma_j\sigma_i - \sigma_j\sigma_i\sigma_j),
$$

which vanishes by the quadratic and braid relations, since $h(\sigma_i^2 - \sigma_j^2) = h^2(\sigma_i - \sigma_j)$. Far commutativity of the $\tau_i$ follows from that of the $\sigma_i$, because $h$ is a scalar. So the universal property of $H_n(R, q)$ gives an algebra map $\#$ with $\#(\sigma_i) = \tau_i$. Applying it twice to a generator gives $h - (h - \sigma_i) = \sigma_i$, so $\# \circ \#$ agrees with the identity on generators, hence everywhere: $\#$ is its own inverse and therefore an automorphism. The identity $h - \sigma_i = -\sigma_i^{-1}$ follows from $\sigma_i(\sigma_i - h) = 1$; the relations hold for any constant term of the quadratic over every commutative ring without requiring an inverse of $q$.

**2. $\#$ transposes the blocks.** Write $J_k$ for the Jucys–Murphy elements, $J_1 = 1$ and $J_{k+1} = \sigma_k J_k \sigma_k$. The two signs in $\#(\sigma_k)\,\#(J_k)\,\#(\sigma_k) = \sigma_k^{-1}\,\#(J_k)\,\sigma_k^{-1}$ cancel, so $\#(J_k) = J_k^{-1}$ by induction. The idempotent $e_\lambda$ is the sum, over the standard tableaux $T$ of shape $\lambda$, of the projections onto the joint eigenvectors on which $J_k$ has eigenvalue $q^{2c_T(k)}$, with $c_T(k)$ the content of the cell of $k$. Applying $\#$ turns this projection into the one on which $J_k^{-1}$ has that eigenvalue, that is, $J_k$ has eigenvalue $q^{-2c_T(k)}$. Transposing a tableau changes the sign of every content, so this is the projection of the transposed tableau, whose shape is $\lambda^*$. Transposition is a bijection between the standard tableaux of the two shapes, and summing over $T$ gives $\#(e_\lambda) = e_{\lambda^*}$, which is item 4 of [the cross-checks of the central idempotents](#thm:explicit-central-idempotent-cross-checks); compare Mathas \cite[Ch. 3]{mathas1999}. At $q = 1$ this is the twist by the sign character, $V_\lambda \otimes \mathrm{sgn} \cong V_{\lambda^*}$. The central idempotents are non-zero, since $e_\lambda$ acts as the identity on $V_\lambda$, and they are linearly independent because multiplying a vanishing combination $\sum_\mu c_\mu e_\mu = 0$ by $e_\lambda$ leaves $c_\lambda e_\lambda = 0$.

**3. Fixed points.** Applying $\#$ and reindexing by the involution $\lambda \mapsto \lambda^*$,

$$
  \#(\sigma_{\mathrm{shell}}) \;=\; \sum_\lambda x_\lambda\, e_{\lambda^*} \;=\; \sum_\lambda x_{\lambda^*}\, e_\lambda .
$$

The $e_\lambda$ are linearly independent, so $\#(\sigma_{\mathrm{shell}}) = \sigma_{\mathrm{shell}}$ if and only if $x_\lambda = x_{\lambda^*}$ for every $\lambda$.

**Remark (Schur–Weyl reading).** Under quantum Schur–Weyl duality

$$
  V^{\otimes n}
  \;=\;
  \bigoplus_{\lambda\,\vdash\,n}
    V_{\mathcal{U}_q(\mathfrak{gl}_k)}(\lambda)
    \;\otimes\;
    V_{H_n(R, q)}(\lambda),
$$

the block swap $e_\lambda \mapsto e_{\lambda^*}$ is the Hecke-side form of the transpose $\lambda \leftrightarrow \lambda^*$. The transpose is **not** representation duality on the quantum-group side: in general $V_{\mathcal{U}_q(\mathfrak{gl}_k)}(\lambda^*) \not\cong V_{\mathcal{U}_q(\mathfrak{gl}_k)}(\lambda)^*$. For $k = 2$ and $\lambda = (2)$ the two sides have dimensions $1$ and $3$.

Whether $\sigma_{\mathrm{shell}}$ is in fact $\#$-invariant is not settled here. $\square$
