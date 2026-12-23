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

**2. $\#$ transposes the blocks.** Write $\sigma_i' = \#(\sigma_i) = h - \sigma_i$, so $\sigma_i'\sigma_i = -1$. Let $\tilde L_1 = 0$ and $\tilde L_{k+1} = \sigma_k + \sigma_k \tilde L_k \sigma_k$ be the additive Jucys–Murphy elements, and $L_k = 1 + h\tilde L_k$ the multiplicative ones, so that $L_{k+1} = \sigma_k L_k \sigma_k$. On the vector $v_T$ of a standard tableau $T$, with $c$ the content of the cell of $k$, $\tilde L_k$ acts by $q^{c}[c]_q$ and $L_k$ by $q^{2c}$. The additive elements are used because their eigenvalues still separate the tableaux at $q = 1$, where every $L_k$ is $1$.

The claim is $\#(\tilde L_k)\, L_k = -\tilde L_k$. It holds for $k = 1$, and if it holds for $k$ then

$$
  \#(\tilde L_{k+1})\, L_{k+1}
  = (\sigma_k' + \sigma_k'\, \#(\tilde L_k)\, \sigma_k')\, \sigma_k L_k \sigma_k
  = -L_k\sigma_k + \sigma_k'\, \tilde L_k\, \sigma_k
  = -\sigma_k - \sigma_k \tilde L_k \sigma_k ,
$$

where the last step puts in $L_k = 1 + h\tilde L_k$ and $\sigma_k' = h - \sigma_k$. Apply both sides of the claim to $v_T$. Since $q^{2c}$ is a unit, $\#(\tilde L_k)$ acts on $v_T$ by $-q^{-2c} q^{c} [c]_q = q^{-c}[-c]_q$. So $\#$ changes the sign of every content.

Transposing a tableau also changes the sign of every content. Let $u_T$ be the projection onto the line of $v_T$. The differences $q^{c}[c]_q - q^{c'}[c']_q$ that separate $T$ from the other tableaux are units, because they are $\pm$ a power of $q$ times one of $[1]_q, \dots, [n]_q$. Hence $u_T$ is a unit times a product of factors $\tilde L_k - q^{x}[x]_q$, and $\#(u_T)$ is the same product with the contents reversed: it is $1$ on $v_{T^*}$ and $0$ on every other $v_S$, that is, $\#(u_T) = u_{T^*}$. The idempotent $e_\lambda$ is the sum of the $u_T$ over the standard tableaux $T$ of shape $\lambda$, and $T \mapsto T^*$ is a bijection onto those of shape $\lambda^*$. Summing gives $\#(e_\lambda) = e_{\lambda^*}$. For a field and generic $q$ this is item 4 of [the cross-checks of the central idempotents](#thm:explicit-central-idempotent-cross-checks); compare Mathas \cite[Ch. 3]{mathas1999}. At $q = 1$ it is the twist by the sign character, $V_\lambda \otimes \mathrm{sgn} \cong V_{\lambda^*}$.

The $e_\lambda$ are linearly independent over $R$: a combination $\sum_\mu c_\mu e_\mu$ acts on the block $\lambda$ as the scalar $c_\lambda$, and that block is a free module that is not zero, so if the combination is $0$ then $c_\lambda = 0$.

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
