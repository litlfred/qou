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

which vanishes by the quadratic and braid relations, since $h(\sigma_i^2 - \sigma_j^2) = h^2(\sigma_i - \sigma_j)$. Far commutativity of the $\tau_i$ follows from that of the $\sigma_i$, because $h$ is a scalar. So the universal property of $H_n(R, q)$ gives an algebra map $\#$ with $\#(\sigma_i) = \tau_i$. Applying it twice to a generator gives $h - (h - \sigma_i) = \sigma_i$, so $\# \circ \#$ agrees with the identity on generators, hence everywhere: $\#$ is its own inverse and therefore an automorphism. The identity $h - \sigma_i = -\sigma_i^{-1}$ follows from $\sigma_i(\sigma_i - h) = 1$. The formal check is `hash`, `hash_hash` and `hashEquiv`; the relations hold for any constant term of the quadratic, so the Lean works over every commutative ring with no inverse of $q$.

**2. $\#$ transposes the blocks (cited).** In the split semisimple case, twisting the Specht module $S^\lambda$ by $\#$ gives the dual Specht module of $\lambda^*$, which is isomorphic to $S^{\lambda^*}$ (see Mathas, *Iwahori–Hecke algebras and Schur algebras*, Ch. 3, and \cite{dipper-james1986}). Hence $\#(e_\lambda) = e_{\lambda^*}$. At $q = 1$ this is the twist by the sign character, $V_\lambda \otimes \mathrm{sgn} \cong V_{\lambda^*}$. This step is cited and enters the formal statement as the explicit hypothesis `hcited`. The central idempotents are linearly independent because multiplying a vanishing combination $\sum_\mu c_\mu e_\mu = 0$ by $e_\lambda$ leaves $c_\lambda e_\lambda = 0$ (formal check: `linearIndependent_of_orthogonal_idempotents`).

**3. Fixed points.** Applying $\#$ and reindexing by the involution $\lambda \mapsto \lambda^*$,

$$
  \#(\sigma_{\mathrm{shell}}) \;=\; \sum_\lambda x_\lambda\, e_{\lambda^*} \;=\; \sum_\lambda x_{\lambda^*}\, e_\lambda .
$$

The $e_\lambda$ are linearly independent, so $\#(\sigma_{\mathrm{shell}}) = \sigma_{\mathrm{shell}}$ if and only if $x_\lambda = x_{\lambda^*}$ for every $\lambda$. The formal statement of the whole proposition is `shell_schur_weyl_self_duality`.

**Remark (Schur–Weyl reading; not formalised).** Under quantum Schur–Weyl duality

$$
  V^{\otimes n}
  \;=\;
  \bigoplus_{\lambda\,\vdash\,n}
    V_{\mathcal{U}_q(\mathfrak{gl}_k)}(\lambda)
    \;\otimes\;
    V_{H_n(R, q)}(\lambda),
$$

the block swap $e_\lambda \mapsto e_{\lambda^*}$ is the Hecke-side form of the transpose $\lambda \leftrightarrow \lambda^*$. The transpose is **not** representation duality on the quantum-group side: in general $V_{\mathcal{U}_q(\mathfrak{gl}_k)}(\lambda^*) \not\cong V_{\mathcal{U}_q(\mathfrak{gl}_k)}(\lambda)^*$. For $k = 2$ and $\lambda = (2)$ the two sides have dimensions $1$ and $3$. Neither statement is proved here.

Whether $\sigma_{\mathrm{shell}}$ is in fact $\#$-invariant is not settled here. $\square$
