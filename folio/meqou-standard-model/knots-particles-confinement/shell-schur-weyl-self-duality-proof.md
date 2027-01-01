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

which vanishes by the quadratic and braid relations, since $h(\sigma_i^2 - \sigma_j^2) = h^2(\sigma_i - \sigma_j)$. Far commutativity of the $\tau_i$ follows from that of the $\sigma_i$, because $h$ is a scalar. So the universal property of $H_n(R, q)$ gives an algebra map $\#$ with $\#(\sigma_i) = \tau_i$. Applying it twice to a generator gives $h - (h - \sigma_i) = \sigma_i$, so $\# \circ \#$ agrees with the identity on generators, hence everywhere: $\#$ is its own inverse and therefore an automorphism. The identity $h - \sigma_i = -\sigma_i^{-1}$ follows from $\sigma_i(\sigma_i - h) = 1$. This step uses only $\sigma_i^2 = h\sigma_i + 1$ with $h$ a scalar, so it holds for every $h \in R$, and no inverse of $q$ is needed.

**2. $\#$ transposes the blocks.** Write $J_k$ for the Jucys–Murphy elements, $J_1 = 1$ and $J_{k+1} = \sigma_k J_k \sigma_k$. The two signs in $\#(\sigma_k)\,\#(J_k)\,\#(\sigma_k) = \sigma_k^{-1}\,\#(J_k)\,\sigma_k^{-1}$ cancel, so $\#(J_k) = J_k^{-1}$ by induction. On the basis vector $v_T$ of $V_\lambda$ given by a standard tableau $T$, $J_k$ has eigenvalue $q^{2c_T(k)}$, with $c_T(k)$ the content of the cell of $k$. Transposing a tableau changes the sign of every content, so $\#(J_k)$ acts on $v_T$ by the eigenvalue of $J_k$ on the transposed tableau, whose shape is $\lambda^*$.

Suppose first that the eigenvalues of the $J_k$ separate the tableaux by units, as they do when every $q^{2k} - 1$, $1 \leq k \leq n$, is a unit. The projection $E_T$ onto $v_T$ satisfies $J_k E_T = q^{2c_T(k)} E_T$ for every $k$. Applying $\#$, the image of $\#(E_T)$ consists of vectors on which $J_k^{-1}$ has eigenvalue $q^{2c_T(k)}$, and these lie in the block $\lambda^*$. So $\#(e_\lambda) = \sum_T \#(E_T)$ vanishes on every other block, and since $\sum_\lambda \#(e_\lambda) = \#(1) = 1$, it is $1$ on the block $\lambda^*$. Hence $\#(e_\lambda) = e_{\lambda^*}$.

When $q^2 - 1$ is not a unit, for example at $q = 1$, the same argument runs with the elements $\tilde J_k$ defined by $\tilde J_1 = 0$, $\tilde J_{k+1} = \sigma_k + \sigma_k \tilde J_k \sigma_k$, for which $J_k = 1 + h \tilde J_k$. Write $[c] = 1 + q^2 + \cdots + q^{2(c-1)}$ for $c \geq 0$ and $[c] = -q^{2c}[-c]$ for $c < 0$. Then $\tilde J_k$ acts on $v_T$ by $q\,[c_T(k)]$, and these values separate the tableaux by units under the hypothesis of the statement. Induction on $k$ gives $\tilde J_k + \#(\tilde J_k) + h\,\tilde J_k\,\#(\tilde J_k) = 0$, which says $J_k\,\#(J_k) = 1$ without dividing by $h$, and it follows that $\#(\tilde J_k)$ acts on $v_T$ by $q\,[-c_T(k)]$, the value of $\tilde J_k$ on the transposed tableau.

Over a field with $q$ not a root of unity, $(q^2 - 1)(1 + q^2 + \cdots + q^{2(k-1)}) = q^{2k} - 1 \neq 0$, so the hypothesis holds. The [explicit central idempotent](#meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks) of $\lambda$ is the sum of the Lagrange projectors $\pi_T$ in the Jucys–Murphy elements, over the standard tableaux $T$ of shape $\lambda$, and $\tilde J_k\,\pi_T = q\,[c_T(k)]\,\pi_T$. By the separation of tableaux used above, $\pi_T$ is $0$ on $V_\mu$ for every $\mu \neq \lambda$. These sums add up to $1$, so the one for $\lambda$ acts as $1$ on $V_\lambda$, and it is $e_\lambda$. In that case $\#(e_\lambda) = e_{\lambda^*}$ is item 4 of the cross-checks; compare Mathas \cite[Ch. 3]{mathas1999}. At $q = 1$ it is the twist by the sign character, $V_\lambda \otimes \mathrm{sgn} \cong V_{\lambda^*}$. The $e_\lambda$ are linearly independent: a combination $\sum_\mu c_\mu e_\mu = 0$ acts on $V_\lambda$, which is free and non-zero, as multiplication by $c_\lambda$, so $c_\lambda = 0$.

**3. Fixed points.** Applying $\#$ and reindexing by the involution $\lambda \mapsto \lambda^*$,

$$
  \#(\sigma_{\mathrm{shell}}) \;=\; \sum_\lambda x_\lambda\, e_{\lambda^*} \;=\; \sum_\lambda x_{\lambda^*}\, e_\lambda .
$$

The $e_\lambda$ are linearly independent, so $\#(\sigma_{\mathrm{shell}}) = \sigma_{\mathrm{shell}}$ if and only if $x_\lambda = x_{\lambda^*}$ for every $\lambda$.

**Remark (Schur–Weyl reading).** Under [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality)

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
