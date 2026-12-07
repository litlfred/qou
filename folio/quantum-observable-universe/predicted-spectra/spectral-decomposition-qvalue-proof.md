The corollary is mostly bookkeeping. The bare term $\mathcal{Q}_{\mathrm{bare}}$ compares the chain products of parent and daughter, and the knot factors $F$ are defined case by case so that every shell the decay leaves untouched contributes $1$. Once we check that the chain products are well defined and that untouched shells really cancel, the product over $\mathcal{E}_g$ collapses to the single factor of the converting shell, which is part (iv). Part (v), the claim that the embeddable torus knots form a complete basis and that nothing beyond degree $2$ contributes, is a different kind of statement, and we say below exactly how much of it is established.

**Step 1: the chain product is reduced.** We add the nucleons one at a time ([transfer matrix](#prop:beta-decay-transfer-matrix)). Adding nucleon $k$ multiplies each existing chain matrix by the crossing matrix of its pair with $k$, $M_j \leftarrow M_j \cdot T_{j {}^j\!\bowtie_k k}(q)$ for $j < k$, and opens a new chain $M_{k-1}$. Each chain is a $2 \times 2$ matrix in one generator $\sigma_j$, and the Hecke relation $\sigma_j^2 = (q - q^{-1})\sigma_j + 1$ keeps it of the form $a + b\,\sigma_j$. The nuclear word is then

$$
  \mathcal{N}_{Z,N} = \prod_j \bigl(\mathfrak{w}^+_j \sigma_j + \mathfrak{w}^0_j\bigr),
$$

a product of factors in distinct generators taken in increasing order. Expanding it gives words $\sigma_{j_1}\sigma_{j_2}\cdots$ with $j_1 < j_2 < \cdots$. Such a word has no square, no far-commuting pair out of order and no braid pattern $\sigma_i\sigma_{i+1}\sigma_i$, so it is already in Gröbner--Shirshov normal form. This is why no Hecke or Yang--Baxter reduction is needed, and why each chain value $\hat{V}_j = z\,M_j[0][0] + M_j[1][0]$ and their product $P(q)$ are well defined.

**Step 2: untouched shells cancel.** In $\beta^-$ decay one neutron becomes a proton. Every chain that does not pass through the converting nucleon has the same crossing matrices in parent and daughter, so its factor $\hat{V}_j$ is the same in both. Taking the logarithm of the ratio,

$$
  \log_q \frac{P_{\mathrm{dau}}}{P_{\mathrm{par}}}
  = \sum_j \Bigl(\log_q \hat{V}_j^{\mathrm{dau}} - \log_q \hat{V}_j^{\mathrm{par}}\Bigr),
$$

and every term from an unchanged chain is zero. The same reason gives $F = 1$ in the second case of the definition: a shell the decay does not change has the same knot operator before and after, so it cancels in the ratio.

**Step 3: the product collapses (part (iv)).** The first case of the definition sets $F = 1$ for every knot that does not embed on $\Sigma_g$, and Step 2 sets $F = 1$ for every embedded knot whose shell the decay leaves unchanged. Only the shell $\tau(k^*)$ of the converting neutron remains. A finite product in which every factor but one equals $1$ equals that one factor, so

$$
  Q = \mathcal{Q}_{\mathrm{bare}} \cdot F\bigl(\tau(k^*), N\bigr).
$$

**Step 4: which knots are present.** A torus knot $\tau(r,s)$ has genus $(r-1)(s-1)/2$, so the knots that fit on $\Sigma_4$ are those of genus at most $4$: $\tau(2,3), \tau(2,5), \tau(2,7), \tau(3,5)$ at degree $1$, and $\tau(2,9) = \tau(2, 3^2)$ and $\tau(3,4) = \tau(3, 2^2)$ at degree $2$ ([Table 2](#tbl:spectral-decomposition-qvalue-table2-data)). A degree-$3$ knot $\tau(r, s^3)$ with $r, s \geq 2$ and $\gcd(r, s) = 1$ has genus at least $(3-1)(8-1)/2 = 7 > 4$, so the degree tower on $\Sigma_4$ stops at degree $2$. Degree-$1$ knots are already carried by $\mathcal{Q}_{\mathrm{bare}}$ through the distinct vertex weights for proton--proton, neutron--neutron and proton--neutron crossings, so for shells $1$ to $4$ the active factor is $F = 1$ and the first correction comes from the two degree-$2$ knots.

**Step 5: the active factor on a partially filled shell.** For a partially filled degree-$2$ shell the active factor averages the two degree-$2$ knots with their Rosso--Jones weights,

$$
  F_{\mathrm{deg2}}
  = \frac{
      J(\tau(2,9))\, \mathrm{tr}_M(\tau(2,9) \cdot \Delta_\beta)
    + J(\tau(3,4))\, \mathrm{tr}_M(\tau(3,4) \cdot \Delta_\beta)
    }{
      \bigl(J(\tau(2,9)) + J(\tau(3,4))\bigr)\, \mathrm{tr}_M(\Delta_\beta)
    },
$$

where $J(\tau(r,s)) = \sum_{\lambda \vdash r} d_\lambda(q)\, \omega_\lambda^s$ is the Rosso--Jones invariant, the trace of the full twist on each irreducible representation of $H_r(q)$ weighted by its quantum dimension, and $\Delta_\beta = T_{\mathrm{mix}} - T_{nn}$ is the difference between the mixed and the neutron--neutron crossing operators. These weights are the [canonical inner product on the representation ring](#prop:rj-canonical-inner-product), so no free parameter enters.

**Step 6: why the fully filled shell is excluded.** On a filled shell the converting neutron sits in a completely antisymmetric state, so the decay operator $T_{\beta\text{-decay}}(q) = \sigma_0\sigma_1^{-1}$ ([beta decay](#def:beta-decay-skein)) is compressed by the alternating Young symmetriser $e_{(1^3)}$ of $H_3(q)$. At the Markov parameter $z = q^3/(q^2+1)$ the Ocneanu weight of every partition with three rows vanishes ([sign pattern](#rem:y-lambda-sign-pattern)), so $\mathrm{tr}_M(e_{(1^3)}\, x\, e_{(1^3)}) = 0$ for every $x$ in $H_3(q)$. The fourth case of the definition would therefore give $F = 0$ and $Q = 0$, which is not a $Q$-value. This is the reason the corollary is restricted to decays whose converting shell is not full. The plain character ratio is no substitute: for $\Delta_\beta = \sigma_0\sigma_1^{-1}$ the alternating character $(-q^{-1})^{\ell(w)}$ and the trivial character $q^{\ell(w)}$ both give $1$, so their ratio is $1$ and carries no shell information.

**Step 7: status of part (v).** Steps 1 to 4 show that on the stated scope the decomposition has exactly the factors listed and that no knot beyond degree $2$ fits on $\Sigma_4$. That is the precise sense in which no higher-order term appears. The stronger reading of (v), that the six embeddable knots form a complete orthogonal basis of the representation ring of $H_n(q)$, is not proved here. Recovering each irreducible representation from torus-knot data by Möbius inversion, and orthogonality under the Markov inner product, are asserted by the [cohomological embedding](#prop:cohomological-embedding) and are not carried out. Six knots cannot span the representation ring of $H_n(q)$ for every $n$, since its rank is the number of partitions of $n$. Part (v) is therefore established only as the finiteness statement of Step 4. $\square$
