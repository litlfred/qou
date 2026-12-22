# N-Table Tier 2C Audit — `N12` Boson Assignment $Z \leftrightarrow H$ Swap Audit, $T(2,8)$ $(B, H)$ Bar-Grading & Two-Row Plancherel Monotonicity Tie-Breaker (`2026-12-17`)

- **Tracking Issue:** `#15356` (building on swap-ledger context `#14762` / `#14759`)
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BosonLadderWeinbergBarGradingAndPlancherelN12.lean`
- **85-dps Exact Probe & Stamped Witness:**
  - `computations/standard_model/ntable_tier2_n12_boson_swap_audit_probe.py`
  - `computations/standard_model/ntable-tier2-n12-boson-swap-audit.witness.json`
- **Calibration & Anti-Fit Status:** `0` fitted parameters beyond $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$; `selected = "none"`; $q(x) > 1$ varies locally across cosmic and gravitational patches, with $q_0 \approx 1.1099785827513808$ serving solely as our local ambient patch benchmark (`q0Anchor = "proton"`).

---

## 1. Executive Summary & Resolution of the `N12` Swap Ledger (`#14762`)

Named choice `N12` assigns the Standard Model electroweak boson triplet $(W^\pm, Z^0, H)$ to the three positive-genus Bring sub-saturating two-strand even torus links $\{T(2,4), T(2,6), T(2,8)\}$ ($2n \in \{4, 6, 8\}$, Seifert ribbon genera $g_{\mathrm{rib}} \in \{1, 2, 3\}$ with $1 + 2 + 3 = 6 = -\chi(\Sigma_4)$). While set-level carrier results hold symmetrically across carrier permutations (`#14762`), three exact division-free `[CommRing R]` / `[IsStrictOrderedRing R]` theorems resolve the sector-grading and Plancherel-monotonicity structure:

1. **Bar-Grading / Spin-Parity Separation of $T(2,8) = \widehat{\sigma_0^8}$ Into $(B \in A_-, H \in A_+)$ Without Ambiguity (`bar_grading_direct_sum_and_disjointness`, `t28_bar_grading_separates_b_and_h_and_blocks_sector_swap`, `hecke_carrier_bar_parts_and_plancherel_derivative_2_4_6_8`):**
   - Under the bar involution $\overline{q} = q^{-1}$, $\overline{\sigma} = \sigma^{-1} = \sigma - (q - q^{-1})$ (equivalently channel swap $(x, y) \mapsto (y, x)$ on `SpinChannelPair R`), every carrier $\sigma^{2n}$ splits into a pure scalar bar-even part $\sigma^{2n} + \sigma^{-2n} = q^{2n} + q^{-2n} \in A_+$ (spin-$0$ scalar sector, $2s = 0$, zero $[2]_q$ denominator) and a bar-odd vector part $\sigma^{2n} - \sigma^{-2n} \in A_-$ (spin-$1$ vector sector, $2s = 2$) satisfying the exact discrete Plancherel-derivative identity
     $$(q - q^{-1})(\sigma^{2n} - \sigma^{-2n}) = \bigl(2P_n(q - q^{-1}) - 2P_{n-1}(q - q^{-1})\bigr)\bigl(2\sigma - (q - q^{-1})\bigr).$$
   - At $2n = 8$ ($T(2,8)$), $A_+$ uniquely isolates the neutral scalar Higgs $H_8 = (q^8 + q^{-8}, q^8 + q^{-8})$ (`skewCharge = 0`) while $A_-$ isolates the pre-mixing $\mathrm{U}(1)_Y$ hypercharge vector $B_8 = (q^8 - q^{-8}, -(q^8 - q^{-8}))$. Because Weinberg mixing $Z = c W^3 - s B$, $\gamma = s W^3 + c B$ is linear over $R$, both $Z$ and $\gamma$ remain strictly inside $A_-$, and $A_+ \cap A_- = \{0\}$ whenever $2$ is regular in $R$: **spin-$1$ $Z \in A_-$ can never equal or swap sector with spin-$0$ $H \in A_+$ without violating bar-parity / Lorentz spin grading.**
   - Simultaneously, for any linear skew charge and orthogonal rotation $c^2 + s^2 = 1$, $Q(Z)^2 + Q(\gamma)^2 = Q(W^3)^2 + Q(B)^2$, recording transparently why simultaneous neutrality $Q(Z) = Q(\gamma) = 0$ requires $Q(W^3) = Q(B) = 0$ rather than arising from non-degenerate $\sigma$-odd skew charges.

2. **Strict Positivity & Monotonicity of Both Two-Row Markov / Plancherel Observables Across $2n \in \{2, 4, 6, 8\}$ for Every $q(x) > 1$ (`plancherelTwoP_laurent_schur_identity`, `plancherelTwoP_steps_and_strict_monotonicity_2_4_6_8`, `ocneanuTwoRowCleared_partition_and_strict_monotonicity`):**
   - Weighting the $\sigma_0^{2n} \in H_2(R, q)$ eigenvalues $(q^{2n}, (-q^{-1})^{2n}) = (q^{2n}, q^{-2n})$ on $(2)$ and $(1,1)$ by the two-row Wenzl–Plancherel weights $(q/[2]_q, q^{-1}/[2]_q)$ yields the exact Laurent–Binomial identity for all $n \in \mathbb{N}$:
     $$(q + q^{-1}) \cdot 2P_n(q - q^{-1}) = q^{2n+1} + q^{-(2n+1)}.$$
   - Both $2P_n(q - q^{-1})$ and the $[2]_q^2$-cleared two-row $\mathrm{SU}(2)$ Reshetikhin–Turaev / Ocneanu Markov trace $M_{2n}(q) = (q^2 + 1 + q^{-2})q^{2n} + q^{-2n}$ satisfy strict positivity and strict monotonicity across $2n = 2 < 4 < 6 < 8$ for **every** $q(x) > 1$:
     $$0 < 1 < 2P_1 < 2P_2 < 2P_3 < 2P_4 \qquad\text{and}\qquad 0 < M_2(q) < M_4(q) < M_6(q) < M_8(q).$$

3. **$Z \leftrightarrow H$ Swap Falsification Certificate Across All $3! = 6$ Carrier Permutations (`unique_monotone_carrier_permutation_4_6_8`, `inverted_wz_permutations_violate_weinberg_universally`, `zh_swap_falsification_certificate`):**
   - Among all $3! = 6$ permutations $(c_W, c_Z, c_H)$ of $\{4, 6, 8\}$, $(4, 6, 8)$ is the **unique** monotone assignment ($F(c_W) < F(c_Z) < F(c_H)$).
   - All three $c_Z < c_W$ permutations (`(6,4,8)`, `(8,4,6)`, `(8,6,4)`) violate Weinberg mixing $\cos\theta_W = m_W/m_Z < 1$ ($\sin^2\theta_W < 0$, tachyonic Sirlin $M_W^2 < 0$) universally for every $q > 1$.
   - Swapping $Z \leftrightarrow H$ (`(4, 8, 6)`: $W \leftrightarrow T(2,4)$, $Z \leftrightarrow T(2,8)$, $H \leftrightarrow T(2,6)$) triggers three independent algebraic and quantitative collapses:
     1. **Bare Plancherel & Ocneanu Ordering Reversal ($\forall q > 1$):** $2P_3(h) < 2P_4(h)$ and $M_6(q) < M_8(q)$, reversing $M_{\mathrm{bare}}(Z) < M_{\mathrm{bare}}(H)$.
     2. **Universal Scale-Free Weinberg–Sirlin vs $[3]_q v / 6$ Higgs Collapse ($\forall h \neq 0$):** Cancelling $v^2$, $\pi\alpha_{\mathrm{EM}}$, $1 - \Delta r$, $6/5$, and $C_{\mathrm{loop}}$ identically, the ratio of Sirlin-derived Higgs squared masses is purely
        $$\frac{m_{H,\mathrm{Sirlin}}^2(4, 8, 6)}{m_{H,\mathrm{Sirlin}}^2(4, 6, 8)} = \frac{\bigl(2P_3(h)(4 + h^2)\bigr)^2 - 16\bigl(2P_2(h)\bigr)^2}{\bigl(2P_4(h)(4 + h^2)\bigr)^2 - 16\bigl(2P_2(h)\bigr)^2} < 1,$$
        with denominator gap $(4 + h^2)^2\bigl((2P_4(h))^2 - (2P_3(h))^2\bigr) > 0$. At $q_0$, the square root is `0.63593712`, collapsing tree Sirlin $m_H$ from `123.1376 GeV` (`-1.41%` vs $[3]_{q_0} v / 6 = 124.9034\;\mathrm{GeV}$) down to `78.3078 GeV` (**`-37.31%` collapse**).
     3. **Georgi–Quinn–Weinberg $\Lambda^{\mathrm{even}}\mathbf{5}$ UV Ceiling Violation ($1 \le 25 h^2$):** Whenever $25 h^2 \ge 1$ (holding at $q_0$ where $25 h_0^2 \approx 1.09266 > 1$), $\sin^2\theta_W^{\mathrm{swap}} > 3/8 = 0.375$ (`0.415755` at $q_0$), forcing unphysical negative 1-loop RG running time $t < 0$ from $\sin^2\theta_W(M_U) = 3/8$, whereas canonical $(4, 6, 8)$ satisfies $\sin^2\theta_W^{\mathrm{can}} = 0.223474 \in (0, 3/8)$ ($t > 0$) across the entire integer-cleared window $1 \le 25 h^2 \land 16 h^2 \le 1$.

---

## 2. Exhaustive 85-dps `3! = 6` Permutation Table at Local Ambient Benchmark $q_0$

Evaluated at $q_0 = 1.10997858275138080759\dots$ (`WORK_DPS = 95`, `OUT_DPS = 85`, `0` fitted parameters) against PDG 2024 pole masses ($m_W = 80.3692\;\mathrm{GeV}$, $m_Z = 91.1876\;\mathrm{GeV}$, $m_H = 125.20\;\mathrm{GeV}$) and zero-boson-mass spin-$1$ Plancherel benchmark $m_H^{\mathrm{Pl}} = [3]_{q_0} v / 6 = 124.9034\;\mathrm{GeV}$:

| $(W^\pm, Z^0, H)$ Carriers | Bare $P_W < P_Z < P_H$ | $m_Z / m_W$ Pred (vs PDG `1.134609`) | $\sin^2\theta_W$ (GQW $< 0.375$) | $1\mathrm{L}$ $m_H^{(W)}$ / $m_H^{(Z)}$ (vs `125.20 GeV`) | Tree Sirlin $m_H$ (vs $[3]_{q_0} v / 6$) | Verdict |
|---|:---:|---:|---:|---:|---:|---|
| **`(T(2,4), T(2,6), T(2,8))`** | **PASS** | **`1.134807` (`+174.7 ppm`)** | **`0.223474` (PASS)** | **`125.230` (`+0.024%`) / `125.208` (`+0.006%`)** | **`123.138 GeV` (`-1.41%`)** | **Canonical unique survivor** |
| `(T(2,4), T(2,8), T(2,6))` ($Z \leftrightarrow H$ swap) | FAIL ($P_4 > P_3$) | `1.308286` (`+153,071.9 ppm`, `876×` worse) | `0.415755` (**FAIL `> 3/8`**) | `108.624` (`-13.24%`) / `94.204` (`-24.76%`) | `78.308 GeV` (**`-37.31%`**) | Falsified (Plancherel, GQW & Sirlin) |
| `(T(2,6), T(2,4), T(2,8))` ($W \leftrightarrow Z$ swap) | FAIL ($P_3 > P_2$) | `0.900569` (`-206,273.2 ppm`) | `-0.233007` (**FAIL `< 0`**) | `111.559` (`-10.90%`) / `140.551` (`+12.26%`) | Tachyonic ($M_W^2 < 0$) | Falsified ($\forall q > 1$) |
| `(T(2,6), T(2,8), T(2,4))` (3-cycle) | FAIL ($P_2 < P_3$) | `1.165467` (`+27,197.6 ppm`) | `0.263793` (PASS) | `86.203` (`-31.15%`) / `83.921` (`-32.97%`) | `78.017 GeV` (**`-37.54%`**) | Falsified (Plancherel & Sirlin) |
| `(T(2,8), T(2,4), T(2,6))` (3-cycle) | FAIL ($P_4 > P_2$) | `0.781154` (`-311,521.3 ppm`) | `-0.638803` (**FAIL `< 0`**) | `83.935` (`-32.96%`) / `121.914` (`-2.62%`) | Tachyonic ($M_W^2 < 0$) | Falsified ($\forall q > 1$) |
| `(T(2,8), T(2,6), T(2,4))` ($W \leftrightarrow H$ swap) | FAIL ($P_4 > P_3 > P_2$) | `0.876878` (`-227,154.1 ppm`) | `-0.300534` (**FAIL `< 0`**) | `74.773` (`-40.28%`) / `96.750` (`-22.72%`) | Tachyonic ($M_W^2 < 0$) | Falsified ($\forall q > 1$) |

---

## 3. Literature Checked

1. **Peskin, M. E., & Schroeder, D. V. (1995).** *An Introduction to Quantum Field Theory*, Addison-Wesley, Ch. 20: electroweak $\mathrm{SU}(2)_L \times \mathrm{U}(1)_Y \to \mathrm{U}(1)_{\mathrm{EM}}$ gauge mixing $m_W = m_Z \cos\theta_W$, Lorentz spin-$1$ vector vs spin-$0$ radial Higgs scalar separation, and independence of tree-level $m_H^2 = 2\lambda v^2$ from pure gauge kinematics when $\lambda$ is left free.
2. **Georgi, H., Quinn, H. R., & Weinberg, S. (1974).** *Hierarchy of interactions in unified gauge theories*, Phys. Rev. Lett. **33**, 451–454: UV unification ceiling $\sin^2\theta_W(M_U) = 3/8$ on chiral $\mathbf{5} \oplus \Lambda^2\mathbf{5}$ representations and downward 1-loop RG running lowering $\sin^2\theta_W(\mu)$ strictly below $3/8$ for all $\mu < M_U$ ($t > 0$).
3. **Sirlin, A. (1980).** *Radiative corrections in the $\mathrm{SU}(2)_L \times \mathrm{U}(1)$ theory: a simple renormalization framework*, Phys. Rev. D **22**, 971–981: on-shell relation $M_W^2 \sin^2\theta_W (1 - \Delta r) = \pi\alpha_{\mathrm{EM}} v^2$ linking the electroweak gauge-boson masses and Weinberg mixing angle to $(\alpha_{\mathrm{EM}}, G_F)$.
4. **Wenzl, H. (1988).** *Hecke algebras of type $A_n$ and subfactors*, Invent. Math. **92**, 349–383, and **Geck, M., & Pfeiffer, G. (2000).** *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, Oxford Univ. Press, Ch. 8–9: two-row $H_2(R, q)$ Schur elements $c_{(2)}(q) = q^{-1}[2]_q$, $c_{(1,1)}(q) = q[2]_q$, Plancherel weights $(q/[2]_q, q^{-1}/[2]_q)$, and Reshetikhin–Turaev / Ocneanu two-row Markov weights $([3]_q/[2]_q^2, 1/[2]_q^2)$.
5. **Particle Data Group — Navas, S., et al. (2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001: experimental pole-mass benchmarks $m_W = 80.3692 \pm 0.0133\;\mathrm{GeV}$, $m_Z = 91.1876 \pm 0.0021\;\mathrm{GeV}$, and $m_H = 125.20 \pm 0.11\;\mathrm{GeV}$ (used strictly at the empirical comparison boundary; zero empirical floats enter Lean).

---

## 4. Epistemic Boundary & Premise Isolation

In strict compliance with `#14762` (`2026-12-15` owner ruling) and the mathematical-model discipline:
- Bar-grading (`A = A_+ ⊕ A_-`, `A_+ ∩ A_- = {0}`) proves without any free parameter that at $T(2,8) = \widehat{\sigma_5^8}$ the spin-$0$ Higgs scalar $H \in A_+$ and spin-$1$ pre-mixing hypercharge vector $B \in A_-$ inhabit orthogonal $\mathbb{Z}/2$-sectors, and that spin-$1$ $Z \in A_-$ cannot swap sector with spin-$0$ $H \in A_+$.
- Two-row Schur–Plancherel and Ocneanu–Markov traces both satisfy $P_2 < P_4 < P_6 < P_8$ and $M_2 < M_4 < M_6 < M_8$ strictly for every $q(x) > 1$.
- Linking that proved carrier trace monotonicity (or `[3]_q v / 6` Sirlin consistency) to the physical boson mass assignment is isolated honestly in the zero-instance class `BosonTripletPlancherelOrderingPremise` (`selected = "none"`), with both constructive `ℤ` satisfiability (`(4, 6, 8)`) and `Z ↔ H` swap refutability (`¬ (4, 8, 6)`) proved in Lean's kernel.
