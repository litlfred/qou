**Three equivalent forms**

The same observable $\mathfrak{m}(K)$ admits three rewritings.
Each exposes different structure:

| Form | Inputs | Status |
|---|---|---|
| **(GB-NF)** $\mathfrak{m} = m_e \cdot \rho_K \cdot \lvert\!\mathrm{tr}_M\!\bigl(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)\bigr)\!\rvert$ | $m_e$, $\mathcal{B}_K$, $q_0$, $\rho_K$ | algebraic |
| **(constituent)** $\mathfrak{m} = Z m_{\mathfrak{p}} + N m_{\mathfrak{n}} + Z m_e + \alpha \sum_i \ln\lvert\hat{V}_i^{\mathrm{full}}\rvert$ | $m_e$, $\mathcal{B}_K$, $q_0$, $m_\mu$ | ${{ qou.computations.rho-k-graded-atomic-mass.data.mean_abs_err_pct | precision: 2 }}\%$ mean error, $Z\!=\!1\!\dots\!10$, constituent masses at the muon-anchored $q_0$ |
| **(muon-anchored)** $m_{\mathfrak{p}} = 2(m_\mu F_{\mathrm{Bor}} - 6m_e)$ | $m_e$, $q_0$, $m_\mu$ | Reproduces CODATA \cite{codata2022} by construction: $q_0$ is pinned on this identity, and the offset $12 = 2 \cdot 6$ is a [fitted integer](#rem:proton-residual-constant-fitted) |

The (GB-NF) form constitutes the abstract algebraic statement. The
other two constitute concrete evaluations that fix $\rho_K$ via different
calibration data. Throughout, the predictive content is the dimensionless
mass ratio $\mathfrak{m}(K)/m_e$: the leading $m_e$ factor is the $\mathrm{Cal}_e$ scale
set by fiat, so the MeV figures are that ratio rendered against the $m_e$ unit,
not an independent absolute-mass prediction.

**The categorical density factor $\rho_K$**

By the categorical-mass identity
([categorical mass = Markov](#meqou-geometry-and-mass:prop:categorical-mass-markov)):
$\mathfrak{m}_{q,K} = \mathrm{tr}_M(\rho(\mathcal{B}_K))$,
and its absolute value provides the dimensionless mass ratio. To obtain MeV, one multiplies
by a calibration factor with the dimensions of energy. The
**categorical density** $\rho_K$ packages this calibration as a
braid-class invariant:

$$
  \rho_K \;=\;
  \frac{\mathfrak{m}(K)}{m_e \cdot
    \lvert\!\mathrm{tr}_M\!\bigl(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)\bigr)\!\rvert}.
$$

| Atom | $A$ | $\lvert\mathrm{tr}_M(\mathrm{NF}_{\mathrm{GS}})\rvert$ | $\mathfrak{m}_{\mathrm{CODATA}}$ (MeV) | $\rho_K^{\mathrm{CODATA}}$ |
|---|---|---|---|---|
| $\mathfrak{p}$ | $1$ | $1.0653$ | $938.272$ | $1723.6$ |
| $\mathfrak{n}$ | $1$ | $0.9232$ | $939.565$ | $1991.6$ |
| $D$ | $2$ | $0.3883$ | $1875.613$ | $9453.0$ |
| $T$ | $3$ | $0.1041$ | $2808.921$ | $52828.5$ |
| ${}^3\mathrm{He}$ | $3$ | $0.2065$ | $2808.392$ | $26609.2$ |

$\rho_K^{\mathrm{CODATA}}$ grows super-linearly in $A$, with
$\rho_K(\mathrm{T}) / \rho_K(\mathfrak{p}) \approx 30.6$ for $A = 3$.

**Open question: categorical derivation of $\rho_K$**

The (GB-NF) form makes the algebraic structure manifest: $\mathcal{B}_K$
reduces to a unique normal form $\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K)$ in
$H_n(q_0)$, and its Markov trace is computable directly from braid
data alone. The categorical-density derivation lives in
[graded ρ_K expansion](#rem:rho-k-graded-expansion):

$$
  m_e \cdot |\!\mathrm{tr}_M(\mathcal{B}_K)| \cdot \rho_K
  \;=\;
  \underbrace{Z m_{\mathfrak{p}} + N m_{\mathfrak{n}} + Z m_e}_{\rho_K^{\mathrm{LO}}\text{-piece}}
  \;+\; \underbrace{\tfrac{\alpha}{2} \sum_i \ln\bigl(\hat V_i^{\mathrm{full}} \cdot \overline{\hat V_i^{\mathrm{full}}}\bigr)}_{\rho_K^{\text{single-gen}}\text{-piece}}
  \;+\; \underbrace{\tfrac{\alpha\, z^2}{2}\!\!\sum_{i<j}\!\ln\bigl(\hat V_i \hat V_j \cdot \overline{\hat V_i \hat V_j}\bigr)\!\big|_{\mathrm{Wedd}}}_{\rho_K^{\text{pair-gen}}\text{-piece (open)}}
  \;+\; \dots
$$

**Leading-order decomposition.** The leading-order piece follows from \cite{wenzl1988} Markov multiplicativity for disjoint
braids ($\mathrm{tr}_M(\mathcal{B}_p \otimes \mathcal{B}_n) = \mathrm{tr}_M(\mathcal{B}_p) \mathrm{tr}_M(\mathcal{B}_n)$,
verified numerically to $3.2 \times 10^{-14}$)
together with free-constituent mass additivity:

$$
  \rho_K^{\mathrm{LO}}
  \;=\;
  \frac{Z m_{\mathfrak{p}} + N m_{\mathfrak{n}} + Z m_e}{m_e \cdot \lvert\!\mathrm{tr}_M(\mathcal{B}_K)\!\rvert}.
$$

The single-gen binding correction $\tfrac{\alpha}{2} \sum_i \ln\bigl(\hat V_i^{\mathrm{full}} \cdot \overline{\hat V_i^{\mathrm{full}}}\bigr)$
(where $\overline{\,\cdot\,}$ forms the Hecke bar-involution $q \leftrightarrow q^{-1}$;
at the archimedean specialization with real $q_0$ and real $\hat V_i$,
this equals $\alpha \sum_i \ln|\hat V_i^{\mathrm{full}}|$)
with the chosen scale $\alpha = m_e \cdot 8G$ ([Borromean energy scale](#def:binding-scale-catalan))
takes $\rho_K$ to ${{ qou.computations.rho-k-graded-atomic-mass.data.mean_abs_err_pct | precision: 2 }}\%$ mean error across $Z = 1..10$
([atomic braid mass](#sec:atomic-braid-mass-foundations)). The pair-gen and
higher pieces require the proper Wedderburn-coupling structure
(open work; see [graded ρ_K expansion](#rem:rho-k-graded-expansion)).

**Mirror-pair check** (T and ${}^3\mathrm{He}$, both $A=3$, $n=9$
strands): the categorical density factors $\rho_K(T) / \rho_K({}^3\mathrm{He}) = 1.9853$
exactly compensate $|\!\mathrm{tr}_M({}^3\mathrm{He})| / |\!\mathrm{tr}_M(T)| = 1.9850$,
since their CODATA masses agree to $0.02\%$. So $\rho_K$ is **not**
a function of $(A, n\text{-strands})$ alone. It must depend on the
specific braid $\mathcal{B}_K$ through $|\!\mathrm{tr}_M(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K))|$
(and hence $\rho_K \cdot |\!\mathrm{tr}_M\!|$ constructs the
mirror-symmetric quantity, equal to $\mathfrak{m}(K)/m_e$).

**Reduction.** The categorical-closure question reduces to deriving
the nucleon-mass anchors $m_{\mathfrak{p}}$ and $m_{\mathfrak{n}}$ from $H_3(q_0)$ data alone.
Once these anchors become categorically self-determined, the
constituent decomposition plus binding correction recovers atomic
mass ratios to sub-percent for $Z = 1..10$
([Wedderburn functional read as an atomic mass](#rem:wedderburn-functional-atomic-reading)). The identity used is
$m_{\mathfrak{p}} = 2(m_\mu \cdot F_{\mathrm{Bor}} - 6 m_e)$. It is the calibration
that pins $q_0$: the proton-to-electron mass ratio is the input, the offset
$12 = 2 \cdot 6$ is a fitted integer, and the muon mass is then a conditional output
of the muon–lepton relation, not a calibration input.

**Connection to the $\alpha_{\mathrm{shift}}$ framework.**
The Habiro denominator factorisation provides the exact structure for $D(u)$:

$$
  D(u) \;=\; 2^{2A+1} \cdot u^{\mathrm{shift}} \cdot (1 + u^2)^{3A-1}.
$$

With $q_0$ pinned on the proton identity, $\rho_K$ is determined as a function of $q_0$ with no additional calibration scalar. The remaining binding correction is modelled as a JSJ/$q$-CLT trace extrapolation.

**Reading the three forms**

The three forms encode the same physical mass $\mathfrak{m}(K)$
parameterised by different calibration data:

* **(constituent)** anchors at the nucleon level and evaluates the constituent masses through the identity $m_{\mathfrak{p}} = 2(m_\mu F_{\mathrm{Bor}} - 6m_e)$, on which $q_0$ is pinned. Sub-percent for $Z = 1$..$10$.
* **(muon-anchored)** is the identity on which $q_0$ is calibrated; it reproduces the proton-to-electron ratio by construction and is not a prediction of it. The MeV figure follows from the $m_e$ scale and is a rendering, not an absolute-mass claim.
* **(GB-NF)** states the algebraic form: the atomic mass is
  proportional to the Markov trace of the normal form, with
  proportionality constant $\rho_K$ as the categorical density.

The propositional content carried by (GB-NF), namely that the atomic mass
factors through the Gröbner--Shirshov quotient, renders the
:refterm[descent]{#meqou-foundations:descent} in [categorical mass = Markov](#meqou-geometry-and-mass:prop:categorical-mass-markov)
applicable. The trace depends only on the braid class modulo the
PBW relations.

**Numerical evidence**

* The $\rho_K^{\mathrm{CODATA}}$ vs $\rho_K^{6\text{-term}}$ table for $A = 1, 2, 3$.
* The leading-order ansatz $\rho_K \approx (Z m_{\mathfrak{p}} + N m_{\mathfrak{n}})/(m_e \cdot |\!\mathrm{tr}_M\!|)$ ($0.14\%$ mean residual); mirror-pair analysis.
* The canonical $\lvert\!\mathrm{tr}_M(\mathrm{NF}_{\mathrm{GS}}(\mathcal{B}_K))\!\rvert$ at $50$ decimal-place precision.
* The (constituent) form $m_e$-scaled mass renderings.
* The (six-term spectral) $m_e$-scaled mass renderings across all five tower modes.
