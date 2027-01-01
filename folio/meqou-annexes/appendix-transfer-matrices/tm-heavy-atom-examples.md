The light-nucleus examples use only the bare :refterm[transfer matrix]{#meqou-standard-model:transfer-matrix-operator} product. For heavy nuclei, shell corrections from the magic number structure become essential. This section works through the full $Q$-value algorithm. These examples demonstrate the mechanics: a definite $Q$-value output from the :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$, the observed magic numbers and the calibration $m_e$. The worked numbers below are conditional on the three shell-structure conjectures [(C1)–(C3)](#meqou-empirics:rem:shell-construction-rules): the magic-number set is observed, not yet derived from $q$; the dominant-binding-operator selection and the inner-shell cancellation are unproven. Where a residual remains, it is bracketed as an open direction under those conjectures, not absorbed into a free parameter.

Recall: $s = \check{q} - \check{q}^{-1}$ (with $\check{q}^2 = q$), $z = q^3/(q^2+1) = q^2/[2]_q$, $\hbar_q = 1 - q^{-1}$, $E_{\times} = \frac{1}{2}(q - q^{-1})$, and $\hbar_q m_e/3$ the conversion carrying the dimensionless bracket into $\mathrm{MeV}$ ($m_e/3 = E_\times\mu_\times$, with the crossing-count unit $\mu_\times = m_e/(3E_\times)$). Exact $80$-digit bare transfer-matrix $Q$-values at $z(q_0^{(p)}) = q_0^{(p)3}/(q_0^{(p)2}+1)$ are tabulated in [Table A.3](#tbl:master-atlas-decays); the generator-by-generator numerals of Examples 6 and 8 (Tables 3 and 7) and the leading-order half-life of Example 6 retain an earlier normalization and serve only to display the combinatorial structure of the $\binom{A}{2}$ generator sweep. The $Q$-values of Example 7 and of [Table 8](#tbl:tm-heavy-atom-examples-table8-data) are recomputed at $z = q^3/(q^2+1)$ with the derived weak vertex.

**The magic number table**

Conjecturally (C1), shell closures occur at the nucleon counts where the Gröbner--Shirshov word-length histogram is palindromic; the set used is the observed one:

$$
  \mathcal{M} = \{0, 2, 8, 20, 28, 50, 82, 126\}
$$

For nucleon count $X$, see [Table 1](#tbl:tm-heavy-atom-examples-table1-data). When $X$ is magic ($n_{\mathrm{out}} = 0$), the outermost shell is closed and the relevant shell size is $n_{\mathrm{shell}}(X)$.

**The $Q$-value algorithm (summary)**

**Input:** $(Z, N)$, aether deformation parameter $q$.

1. Compute outer shell occupancies for parent $(Z, N)$ and daughter $(Z+1, N-1)$.
2. Compute torus knot Markov traces $\tau(n)$ for each occupancy from the Chebyshev recurrence.
3. Compute bare Skein polynomial ratio $R_{\mathrm{bare}} = \log_q(P_{\mathrm{dau}} / P_{\mathrm{par}})$.
4. Compute shell correction $\Delta_{\mathrm{shell}} = (\text{proton shell change}) + (\text{neutron shell change})$.
5. Add weak vertex $\Delta_{T_{3,5}} = \log_q \mathcal{W}(q) \approx +1.647$, where $\mathcal{W}(q) = q^2(q^{12}+q^8-1)/(q^2+1)^2 \approx 1.1875$ at $q_0$ is the Markov trace of $T_{3,5}$.
6. Convert: $Q = |R_{\mathrm{bare}} + \Delta_{\mathrm{shell}} + \Delta_{T_{3,5}}| \times \hbar_q \cdot m_e/3$.

**Example 6: Carbon-14 ($A = 14$, $Z = 6$, $N = 8$)**

${}^{14}\mathrm{C} \to {}^{14}\mathrm{N}$ ($\beta^-$: $\mathfrak{d} \to \mathfrak{u}$ at one neutron).

This is the anomalously slow decay ($t_{1/2} = 5730$ yr, $\log ft = 9.04$). The reading proposed here is that the shell structure is responsible; the size of the effect is not computed.

See [Table 2](#tbl:tm-heavy-atom-examples-table2-data). The parent has a closed neutron shell at $n = 8$. The daughter breaks it ($N = 8 \to N' = 7$).

**Parent** ${}^{14}\mathrm{C}(6, 8)$: 13 generators, $\binom{14}{2} = 91$ matrix multiplications. Nucleon ordering: $[\underbrace{\mathfrak{p} \cdots \mathfrak{p}}_{6} \underbrace{\mathfrak{n} \cdots \mathfrak{n}}_{8}]$. The converting neutron (position 6) affects $\sigma_0$ through $\sigma_6$.

See [Table 3](#tbl:tm-heavy-atom-examples-table3-data). Generator $\sigma_6$ carries nearly half the total energy change ($-1.660$ of $-3.361$). Its chiral degree $k_6 = 7$ means all 7 crossings with downstream nucleons change type.

The parent's 8-neutron shell is closed. It is stated here, not computed, that the Skein polynomial factors: $J_{8\mathfrak{n}}(q) = J_{\mathcal{N}(0,2)}(q)^4 \cdot (\text{linking factors})$. Breaking one neutron pair destroys this factorization. A suppression of the matrix element by this factor is proposed; it is not computed here. Combined with the spin-parity mismatch ($0^+ \to 1^+$), this is expected to suppress $|\mathcal{M}|^2$ strongly; the size of the suppression is not computed here.

Leading-order: $t_{1/2} \approx 6690$ yr vs observed $5730$ yr. This figure uses the earlier normalization; the recomputed $Q$-value misses by $-39\%$ ([Table 8](#tbl:tm-heavy-atom-examples-table8-data)), which the $Q^5$ phase-space factor would amplify. In the recomputed algorithm the shell term for ${}^{14}$C is negative ($\Delta_{\mathrm{shell}} \approx -4.50$) and lowers $Q$.

**Example 7: Cobalt-60 ($A = 60$, $Z = 27$, $N = 33$)**

${}^{60}\mathrm{Co} \to {}^{60}\mathrm{Ni}$ ($\beta^-$). An allowed Gamow--Teller transition where the daughter gains a proton shell closure.

See [Table 4](#tbl:tm-heavy-atom-examples-table4-data). The daughter has $Z' = 28$, a closed proton shell.

Each outer-shell occupancy contributes a torus-knot Markov trace $\tau(n)$. See [Table 5](#tbl:tm-heavy-atom-examples-table5-data).

$R_{\mathrm{bare}} = +5.068$ (from $\binom{60}{2} = 1770$ multiplications; [Table A.3](#tbl:master-atlas-decays)).

$$
  \Delta_{\mathrm{shell}} = \underbrace{(\log_q \tau(8) - \log_q \tau(7))}_{\text{proton: } +2.34} + \underbrace{(\log_q \tau(4) - \log_q \tau(5))}_{\text{neutron: } +1.46} = +3.79
$$

The proton shell closure ($+2.34$) dominates: the daughter gains the stability of a closed $Z = 28$ shell.

$$
  Q = |{5.068 + 3.79 + 1.65}| \times \hbar_q \cdot m_e/3 \approx 0.177 \text{ MeV}
$$

$\mathcal{Q}_{\mathrm{exp}} = 2.8228$ MeV \cite{ame2020}. Error: $-94\%$. The algorithm does not capture this transition.

**Example 8: Bismuth-210 ($A = 210$, $Z = 83$, $N = 127$)**

${}^{210}\mathrm{Bi} \to {}^{210}\mathrm{Po}$ ($\beta^-$). The heaviest nucleus in the verification table, requiring $\binom{210}{2} = 21{,}945$ multiplications.

See [Table 6](#tbl:tm-heavy-atom-examples-table6-data). Both parent counts sit one above a magic number. The daughter's neutron count $N' = 126$ hits a magic closure.

209 generators, each carrying up to 209 crossings at $\sigma_0$. At generator $\sigma_i$:
- $j < 83$: $T_{pp}$
- $83 \leq j < 210$: $T_{\mathrm{mix}}$ if $i < 83$, $T_{nn}$ if $i \geq 83$

The converting neutron (position 83) affects $\sigma_0$ through $\sigma_{83}$. The daughter gains a closed neutron shell at $N' = 126$. The proton count moves from $n_{\mathrm{out}} = 1$ to $n_{\mathrm{out}} = 2$.

See [Table 7](#tbl:tm-heavy-atom-examples-table7-data). The computation is exact. Every jet order through the $209$-jet is included in the product.

**Summary: shell structure across the periodic table**

See [Table 8](#tbl:tm-heavy-atom-examples-table8-data).

With the canonical Markov parameter and the derived weak vertex, the algorithm misses every measured $Q$-value by tens of percent or more; ${}^{14}\mathrm{C}$ comes closest ($-39\%$), though for ${}^{14}$C and ${}^{137}$Cs (parent $N$ magic) the number is not backed by the [corollary](#meqou-standard-model:cor:spectral-decomposition-qvalue), whose fully-filled case is degenerate there.

The shell correction is the discrete structure of the Skein polynomial already present in the framework. Quantitative computation requires deriving the magic numbers from $q$ and determining the shell energy scale $\lambda_{\mathrm{shell}}$.
