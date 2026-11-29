# Audit: Scorecard Bean `qou-aemd` — $\alpha_{\mathrm{EM}}^{-1}$ & Rydberg $R_\infty$ Form-B Conditional Discharge, Catalan–Apéry `< 10^{-15}` `LawvereCut`s, & Form-C Narrowing (`2026-11-28`)

## 1. Scope & Anti-Fit / Anchor Discipline

This audit records the Lean 4 formalization and 85-dps proton-pinned numerical verification for Scorecard Bean `qou-aemd` ($\alpha_{\mathrm{EM}}^{-1}$ and Rydberg $R_\infty h c$ in `ACCURACY.md` Table 3.3a):

- **Substrate anchor (owner ruling `2026-11-28`):** strictly proton-pinned (`physical_proton`, `q0Anchor = "proton"`),
  $$q_0^{(p)} = 1.1099785827513808075916690956107688798744991218736\dots$$
  computed at `WORK_DPS = 115` and emitted at `OUT_DPS = 85` (`0` `float64`, `0` inline CODATA/PDG literals, `0` active muon-pin figures).
- **Anti-fit discipline (`STRICT NO FITTING, EXCEPT CAL-1/2/3`):** `selectedCandidate = "none"`. Every two-loop comparison below is a diagnostic test of pre-existing structural invariants (Bloch-$B_3$ trilogarithm defect, QED Sommerfield–Petermann / Jost–Luttinger coefficients, and Woronowicz `O_q(SU(2))` Haar spin-$1/2$ variance from `#10022`).
- **Companion artifacts:**
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmBlochCatalanConditionalDischarge.lean` (`0 sorry`, **`0 Real.*`**, `0` `[Field]` / `field_simp`, `0` `Coev`, `0` `QOU/Transcendental/` imports);
  - `folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/AlphaEmBlochSuslinRealBridge.lean` (`0 sorry`, standard 3 axioms only);
  - `computations/probes/alpha_em_bloch_suslin_and_schwinger_gap_probe.py` + `computations/probes/alpha-em-bloch-suslin-and-schwinger-gap-probe.witness.json`.

---

## 2. Complete Premise Audit: What Is Now Unconditionally Proved vs What Remains Open

### 2.1 Premises Discharged Unconditionally on `main` + This Tranche

| Legacy / Scorecard Premise | Current Status | Exact Lean Theorem |
| :--- | :--- | :--- |
| `ArchimedeanLimit x` on `[0, 1)` (including $q_0^{-1} \approx 0.9009$ and $q_0^{-2} \approx 0.8117$) | **PROVED unconditionally** (`0` open Tauberian assumptions; refuted for $x < -1$) | `AlphaEmBlochSuslinRealBridge.archimedeanLimit_Ico_zero_one`, `archimedeanLimit_hyperbolic_inv_and_inv_sq` |
| `BlochSuslinUniqueness` ($\mathbb{R}$-slice) vs `BlochSuslinRigidity` ($\mathbb{C} \setminus \{0,1\}$) | **PROVED unconditionally on $\mathbb{C} \setminus \{0,1\}$** ($\mathbb{R}$-slice vanishes by `real_slice_eq_zero`; `blochSuslinRigidity_blochD` + `figure8_calibration_complex` hold on $\mathbb{C} \setminus \{0,1\}$) | `AlphaEmBlochSuslinRealBridge.bloch_suslin_rigidity_discharged` |
| `BringZeroModeBlochClass` ($2/(3\pi) = b_1(\Sigma_4)/\mathrm{Area}(\Sigma_4)$) | **BYPASSED / DISCHARGED unconditionally** from finite $S_5$ regular map ($\chi = 30 - 60 + 24 = -6$, $g = 4$, $b_1 = 8$, matching $g(T(2,9)) + g(T(3,5)) = 4 + 4 = 8$) | `AlphaEmConditionalReduction.em_bringZeroMode_from_finite_map`, `AlphaEmBlochCatalanConditionalDischarge.bring_finite_map_and_torus_carrier_betti_eight` |
| $[9]_q [10]_q$ Clebsch–Gordan tree algebra, signed bar-odd $-h^2$ photon join, constant Form-B measure $\mu_L = \mu_1$, & 4-topology tadpole cancellation $(1 - h^2 \alpha)$ | **PROVED unconditionally** over `[CommRing R]` | `em_carrier_product_clebsch_gordan`, `em_formB_all_loop_reduction`, `four_topology_bar_hermitian_moment_sum` |
| Woronowicz `O_q(SU(2))` Haar spin-$1/2$ variance $\leftrightarrow$ Schwinger $\frac{1}{2\pi}$ / heat-kernel $a_0 = \frac{1}{4\pi}$ / Bring $\mu_1 = \frac{1}{8\pi}$ lock | **PROVED unconditionally** over `[CommRing R]`: $[2]_q^2 \cdot (4 h(\delta\alpha) h(\alpha\delta)) = 4$, so $([2]_q \mu_1)^2 \cdot (4 p_+ p_-) = 4 \mu_1^2 = a_0^2$ ($[2]_q^2$ cancels identically!) | `AlphaEmBlochCatalanConditionalDischarge.haar_variance_schwinger_heat_kernel_lock` |
| Constructive `< 10^{-15}` (`width = 2 × 10^{-16}`, `0.00000146 ppb`) proton-pinned `LawvereCut.Cut ℚ` enclosures for Form-B & Form-C $\alpha_{\mathrm{EM}}^{-1}(q_0^{(p)})$ and $R_\infty / m_e$ | **PROVED unconditionally** over `ℚ` (`0 Real.*`) from stage-26 Catalan $\pi$ (`width < 4.04 × 10^{-18}`) and stage-10 Apéry–Catalan $\zeta(3)$ (`width < 1.12 × 10^{-16}`) | `catalan26_pi_and_apery10_zeta3_enclosures`, `emFormB_and_rydberg_catalan_proton_cut_certified`, `emFormC_and_rydberg_catalan_proton_cut_certified` |
| Non-vacuity / existence of a positive root $\alpha > 0$ for `FormCPinned q α` across $q \in (1, 2]$ (including $q_0^{(p)}$) | **PROVED unconditionally** via IVT despite negative leading cubic coefficient $c_2^{\mathrm{Bloch}} - h^2 H < 0$ | `AlphaEmBlochSuslinRealBridge.formCPinned_exists_on_hyperbolic_Ioc`, `trivialModelFormCPinned` |

### 2.2 Irreducible Physical Premises Still Open (Why `ACCURACY.md` Remains Untouched)

Per Coordinator instruction (*"only touch `ACCURACY.md` if 100% of premises of a scored row become unconditionally derived with zero fitted/selected inputs"*), **`ACCURACY.md` is intentionally NOT modified**:

1. **Form B (`FormBMinimalKernelClass`) retains 2 open physical bridge premises:**
   - **Phase-4 per-loop measure normalization $\mu_1 = \frac{1}{8\pi}$** (`GermPeriodShare μ₁ a₀` + `HeatKernelLeadingCoeff a₀`, ruled open by owner on `2026-07-19`);
   - **Additive self-energy assembly with vanishing connected 2-loop excess ($\Delta_2 = 0$):** $1/\alpha = q [9]_q [10]_q + b_1(\Sigma_4)/\mathrm{Area}(\Sigma_4) + c_0 \alpha + c_1 \alpha^2$.
2. **Form C (`FormCPinned`) retains 2 open physical bridge premises:**
   - **First-principles connected 2-loop period derivation** (`formC_connected_cumulant_iff`): proving from the QOU continuum/lattice action that the connected two-loop measure cumulant supplies $\kappa_2 = \Delta_{B_3}(q_0) / (64\pi^2)$ (`deltaB3 q = deltaReq q α`);
   - **Canonical Form-B vs Form-C arm selection** (bean `qou-aemx`).
3. **Scorecard script hygiene note (recorded, not touched):** `scripts/generate-accuracy-scorecard.py` line 730 still prints the historical text `"conditional on ArchimedeanLimit, BlochSuslinUniqueness, BringZeroModeBlochClass"` in its prose note even though all three named classes are now discharged/bypassed and replaced by `FormBMinimalKernelClass` / `FormCPinned`.

---

## 3. Catalan Stage-26 & Apéry Stage-10 `StagedCut` Tightening (`0 Real.*`)

Building directly on `#10050` (`QOU/Core/CatalanConstantTermPeriodResidues.lean`), `AlphaEmBlochCatalanConditionalDischarge.lean` constructs `aperyZeta3StagedCut : StagedCut` from Apéry's alternating central-binomial series:
$$\zeta(3) = \frac{5}{2} \sum_{m=1}^{\infty} \frac{(-1)^{m-1}}{m^3 \binom{2m}{m}} = \frac{5}{2} \sum_{m=1}^{\infty} \frac{(-1)^{m-1}}{m^3 (m + 1) C_m},$$
proving monotone even partial sums $S_{2N+2}$, antitone odd partial sums $S_{2N+1}$, and unconditional $O(16^{-N})$ width decay from `four_pow_le_odd_mul_centralBinom`. Evaluating stage $N = 26$ for $\pi$ (`27` Catalan terms) and stage $N = 10$ for $\zeta(3)$ (`22` Catalan terms) via `centralBinom_step` certifies:

- $\mathrm{width}(\text{`piCatalanStagedCut`}, 26) = \frac{4}{4^{27} \cdot 55} = 4.03715\dots \times 10^{-18} < 10^{-17}$;
- $\mathrm{width}(\text{`vol41CatalanStagedCut`}, 26) = \frac{8}{3 \cdot 4^{27} \cdot 55^2} = 4.8891\dots \times 10^{-20} < 10^{-19}$;
- $\mathrm{width}(\text{`aperyZeta3StagedCut`}, 10) = \frac{1}{8961778306276224} = 1.11585\dots \times 10^{-16} < 10^{-15}$;
- **`emFormBCatalanCut` (`width = 2 × 10^{-16}`, `1.5 × 10^6 ×` tighter than `#10005`):**
  $$\alpha_{\mathrm{EM}}^{-1}(q_0^{(p)})\big|_{\text{Form B}} \in \left[\frac{1370359991269509123}{10^{16}},\, \frac{1370359991269509125}{10^{16}}\right];$$
- **`emFormCCatalanCut` (`width = 2 × 10^{-16}`):**
  $$\alpha_{\mathrm{EM}}^{-1}(q_0^{(p)})\big|_{\text{Form C}} \in \left[\frac{1370359991736957606}{10^{16}},\, \frac{1370359991736957608}{10^{16}}\right];$$
- **Constructive separation:** `emFormCCatalanLo - emFormBCatalanHi = 467448481 / 10^{16} = +4.67448481 × 10^{-8}` (`+0.34111 ppb`, $> 2.3 \times 10^8$ cut widths).

---

## 4. 85-dps Proton-Pinned Numerical Ledger vs CODATA 2022

Evaluated at $q_0^{(p)}$ against CODATA 2022 (`codata("inverse fine-structure constant") = 137.035999177(21)`, $\sigma = 0.153244\text{ ppb}$; `codata("Rydberg constant times hc in eV") = 13.605693122990(15) eV`):

| Observable / 2-Loop Candidate (`q0Anchor = "proton"`) | $c_{2,\mathrm{add}}$ | Predicted $\alpha_{\mathrm{EM}}^{-1}(q_0^{(p)})$ (first 28 digits) | Residual (`ppb`) | Tension (`σ`) |
| :--- | :--- | :--- | :--- | :--- |
| **Form B** ($\Delta_2 = 0$, $\mu_L = \mu_1$) | `0` | `137.0359991269509124201727005` | `-0.3652258 ppb` | `-2.383σ` |
| **Form C** ($\Delta_{B_3}(q_0) = \zeta(3) - \mathrm{Li}_3(q_0^{-2})$) | `+0.000877818936` | `137.0359991736957606848708289` | **`-0.0241122 ppb`** | **`-0.157σ`** |
| Haar-variance dressed Bloch-$B_3$ ($4 p_+ p_- \cdot c_2^{\mathrm{Bloch}}$) | `+0.000868331080` | `137.0359991731905212650287594` | `-0.0277991 ppb` | `-0.181σ` |
| Bare Haar variance tiling $\frac{p_+ p_- H(q_0)}{8\pi} = \frac{1}{64\pi^2 [2]_{q_0}}$ | `+0.000787282155` | `137.0359991688745520023781775` | `-0.0592943 ppb` | `-0.387σ` |
| Corpus $\theta$-graph product measure $-[3]_{q_0} / (64\pi^2)$ | `-0.004818873566` | `137.0359988703399787693860559` | `-2.2378062 ppb` | `-14.603σ` |
| Unregulated SP $\frac{3}{4}\zeta(3)$ over $(8\pi)^2$ | `+0.002870095624` | `137.0359992797866664257774263` | `+0.7500706 ppb` | `+4.895σ` |
| Unregulated full $\zeta(3)$ over $(8\pi)^2$ | `+0.003826794166` | `137.0359993307339925439976268` | `+1.1218510 ppb` | `+7.321σ` |
| QED 2-loop Sommerfield–Petermann $C_2^{\mathrm{SP}} / \pi^2$ (signed) | `-0.033281877615` | `137.0359973546489962151295348` | `-13.298338 ppb` | `-86.779σ` |
| QED 2-loop $|C_2^{\mathrm{SP}}| / \pi^2$ (magnitude) | `+0.033281877615` | `137.0360008992519082972369977` | `+12.567879 ppb` | `+82.012σ` |
| QED 2-loop Jost–Luttinger $1 / (4\pi^2)$ | `+0.025330295911` | `137.0360004758214319548400368` | `+9.4779581 ppb` | `+61.849σ` |

**Induced Rydberg constant $R_\infty h c = \frac{1}{2} \alpha_{\mathrm{EM}}^2 m_e c^2$ (proton pin):**
- **Form B:** `13.60569313292976317408... eV` (`+0.73056 ppb`, `+2.332σ` combined `(R_∞, m_e)` uncertainty);
- **Form C:** `13.60569312364615994651... eV` (**`+0.04823 ppb`**, **`+0.154σ`** combined `(R_∞, m_e)` uncertainty).

### Key Structural Diagnostics
1. **Why QED Sommerfield–Petermann $C_2^{\mathrm{SP}}$ fails directly:** $C_2^{\mathrm{SP}}/\pi^2 = -0.03328\dots$ is the 3+1D *anomalous magnetic moment* vertex correction ($F_2(0)$), not the Bring-surface vacuum self-energy; it has the **opposite sign** (`-86.8σ`) and is $38\times$ larger than $c_2^{\mathrm{Bloch}} = +0.0008778$.
2. **The $q \to 1$ subtraction $-\mathrm{Li}_3(q_0^{-2})$ is load-bearing:** Unregulated $\zeta(3)$ (`+7.32σ`) and $\frac{3}{4}\zeta(3)$ (`+4.89σ`) overshoot CODATA by $4\times$, whereas subtracting $\mathrm{Li}_3(q_0^{-2}) = 0.9263200169\dots$ (enforcing $\Delta_{B_3}(1) = 0$ in the classical undeformed limit) lands at $\Delta_{B_3}(q_0^{(p)}) = 0.2757368862\dots$ vs $\Delta_{\mathrm{req}}^{\mathrm{CODATA}} = 0.2952194\dots$ (**`-0.157σ`**).
3. **Pure-algebraic Haar variance proximity (`#10022`):** Weighting the squared 1-loop Habiro norm by Woronowicz's spin-$1/2$ Haar variance $p_+ p_- = \frac{1}{[2]_q^2}$ produces the $q$-rational tiling term $\frac{1}{64\pi^2 [2]_{q_0}} = +0.0007873$, which sits within `-0.059 ppb` (`-0.387σ`) of CODATA with zero polylogarithm input, differing from $c_2^{\mathrm{Bloch}}$ by only $10.3\%$.
