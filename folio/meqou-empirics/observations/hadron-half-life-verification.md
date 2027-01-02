The beta-decay framework ([hadron half-life](#meqou-standard-model:def:hadron-half-life)) is compared with measured lifetimes.

**Quantities from $q$ and $\mu_0$**

Apart from the nuclear matrix element and the inputs listed in [Table 6](#tbl:hadron-half-life-verification-table6-data), the half-life formula depends on $q$ and $\mu_0$; the predicted half-lives below take the CODATA \cite{codata2022} value of $G_F^2 m_e^5$ as the dimensional input. The remaining factors are functions of $q$ ([hadron half-life](#meqou-standard-model:def:hadron-half-life)); $m_e$ is a calibration input and $N_v$ is open (Table 1):

See [Table 1](#tbl:hadron-half-life-verification-table1-data).

From $q$ and $\mu_0$, the following are determined:

1. **Skein polynomial**: $P_{\mathcal{N}}(q) = \prod_i \hat{V}_i(q)$.
2. **$Q$-value**: $Q = \mathfrak{S}_q(\mathrm{par}) - \mathfrak{S}_q(\mathrm{dau}) - \mathfrak{S}_q(e)$.
3. **Trace ratio**: $\prod_i |\hat{V}_i^{\mathrm{par}} / \hat{V}_i^{\mathrm{dau}}|^2$, which is not the matrix element.
4. **Sensitivity**: $\partial \ln \Gamma / \partial \ln q \approx 48$.
5. **Self-deformation**: $\Delta q_{\mathrm{eff}} = (A-1)/A^2 \cdot \hbar_q^2$.
6. **Deuteron binding**: not computed in this block; see [deuteron counit skein binding](#def:deuteron-counit-skein-binding).
7. **Parity violation**: Automatic for $q \neq 1$.

**Open computations**

1. **Weak scale crossing count $N_v$.** $N_v := 3v/m_e$, with target $v \approx 246$ GeV; open ([a selected closed form](#rem:n-v-leading-order-derivation)).
2. **$Q$-values for $A > 4$.** Open. The degeneracy factors used in Table 5 are fixed constants evaluated at an auxiliary parameter, not at the Markov parameter ([$Q$-value observation](#rem:qvalue-observation)).
3. **Axial coupling $g_A$.** Not derived. The value $g_A(q_0) \approx 1.277$
   carries the imported naive-quark-model factor $5/3$ and a colour average
   chosen from three candidates listed beside their deviations from
   experiment ($-23\%$, $+46\%$, $+0.1\%$); the closest was kept. That is a
   selection against the target, i.e. a fit under the no-fitting
   discipline, not a prediction.
4. **Fine structure constant $\alpha_{\mathrm{EM}}$.** Not derived in this block.
5. **Shell correction energy scale $\lambda_{\mathrm{shell}}$.** The binding energy of the alpha particle.

**Observed half-lives (NNDC \cite{nndc2024}/ENSDF)**

See [Table 2](#tbl:hadron-half-life-verification-table2-data).

**$Q$ predictions**

The tritium $Q$-value provides the tightest constraint. Incorporating the self-deformation correction yields the corrected half-life prediction:

See [Table 3](#tbl:hadron-half-life-verification-table3-data).

**Full computation with Skein-Coulomb enhancement**

Integrating the Skein-Coulomb Fermi function gives the deviations from the six observed half-lives listed below; no computation in this paper reproduces them:

See [Table 4](#tbl:hadron-half-life-verification-table4-data).

**$Q$-value predictions from $q$**

The $Q$-value is computed from $q$ via the knot operator product, with the fixed degeneracy constants noted in open item 2:

$$
  Q
  = 
  \mathcal{Q}_{\mathrm{bare}}
   \times 
  \prod_{\tau(r,s)} F(\tau(r,s), N)
$$

See [Table 5](#tbl:hadron-half-life-verification-table5-data).

The MAE is $4.5\%$. 

**$T_{3,5}$ weak vertex**

The weak vertex is $T_{3,5}$, an assumption of [the definition of beta decay](#meqou-standard-model:def:beta-decay-skein). The vertex form factor is the canonical Markov trace of the $T_{3,5}$ braid word in $H_3(q)$, the coupling of the rate formula ([hadron half-life](#meqou-standard-model:def:hadron-half-life)), and it has a closed form:

$$
  \mathcal{W}(q) = \mathrm{tr}_{\mathrm{Markov}}\bigl((\sigma_1\sigma_2)^5\bigr)
  = \frac{q^2\,(q^{12} + q^{8} - 1)}{(q^2 + 1)^2},
  \qquad
  \mathcal{W}(q_0) \approx 1.1875 .
$$

The trace is the Wedderburn sum over the two blocks of $H_3(q)$ that the $\mathrm{SU}_q(2)$ Markov trace weights, $\mathcal{W} = y_{(3)}\,q^{10} - y_{(2,1)}$ with $y_{(3)} = (q^4+1)/(q^2+1)^2$ and $y_{(2,1)} = q^2/(q^2+1)^2$; the sign block carries weight zero. Its numerator is $q^{22}\,V_{T_{3,5}}(q^{-2})$ for the Jones polynomial $V_{T_{3,5}}(t) = t^4 + t^6 - t^{10}$ of the torus knot $10_{124}$. At $q = 1$ the value is $\mathcal{W}(1) = 1/4$, so the classical vanishing of the decay rate is carried by $Q \to 0$ and not by the vertex factor. The half-life tables above use the single-crossing approximation and do not consume $\mathcal{W}$.

**Error budget**

The $q$-sourced error propagates through the sensitivity $\partial \ln \Gamma / \partial \ln q \approx 48$.

See [Table 6](#tbl:hadron-half-life-verification-table6-data).



See [Table 7](#tbl:hadron-half-life-verification-table7-data).

The fully $q$-derived prediction is not uniformly reliable: for light nuclei the propagated errors reach $33\%$ (tritium $Q$) and $61\%$ ($g_A$).

**Forbidden transitions**

For first-forbidden transitions, the matrix element suffers suppression. The suppression is attributed to jet cross-terms; this is not computed here.
