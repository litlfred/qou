# Wave 25 Audit: Zero-Fit Long-Baseline Accelerator Oscillations (T2K 295 km, NOvA 810 km, DUNE 1300 km), Cervera–Freund Matter Appearance & Vacuum/Matter CP Asymmetry

- **Date:** 2026-12-24
- **Branch:** `antigravity/lean-wave25-long-baseline-dune-t2k-nova`
- **Status:** Certified zero-fit (`free_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4.24.0 Module (Stage T2, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/LongBaselineNeutrinoCPBridge.lean`
- **Certified Producer & 85-dps Witness (384-bit `python-flint` + 100-dps `mpmath`):**
  `computations/standard_model/long_baseline_neutrino_cp_bridge_probe.py`
  `computations/standard_model/long-baseline-neutrino-cp-bridge.witness.json`

---

## 1. Scope & Upstream Zero-Fit Inputs

Wave 25 completes QOU's neutrino oscillation program by uniting three merged zero-fit QOU inputs (`free_parameters = 0`, `selected = "none"`, zero `N40`):

1. **Wave 16 Bring-Curve $A_4 \subset S_5$ PMNS Mixing & `F3` Ratio (PR `#18933`):**
   - All 7 candidate PMNS arms (`PMNS_W16_A` through `PMNS_W16_G`), predicting $\delta_{\mathrm{CP}} = 258.3^\circ\text{–}259.1^\circ$ (`+0.30σ` to `+0.32σ` vs T2K 2023 $\delta_{\mathrm{CP}} = -1.97 \pm 0.65\;\mathrm{rad} = 247.1^\circ \pm 37.2^\circ$) and $J_{\mathrm{PMNS}} \approx -0.0324$ to $-0.0328$ (near-maximal negative leptonic CP violation!).
   - `F3` Markov-norm ratio $\Delta m^2_{21}/\Delta m^2_{31} = 16 h^2 / [2]_q^2 = 0.0299066$ (`+0.13σ` vs NuFIT 6.0).
2. **Promoted $\sigma = -1$ Fermi Constant $G_F$ (PR `#18946`):**
   - $G_F = 1.16637876817 \times 10^{-5}\;\mathrm{GeV}^{-2}$, giving exact Earth-crust Wolfenstein matter potential
     $$V_{\mathrm{CC}}(\rho) = \sqrt{2}\,G_F\,Y_e\,\rho\,N_A\,(\hbar c)^3 = 3.816233 \times 10^{-14}\;\mathrm{eV} \cdot \left(\frac{\rho}{\mathrm{g/cm}^3}\right) \quad (Y_e = 0.5).$$
3. **Two Zero-Fit Mass-Scale Anchors (`selected = "none"`):**
   - `QOU_F3_markov_x_NuFIT60_dm31` ($\Delta m^2_{31} = 2.513 \times 10^{-3}\;\mathrm{eV}^2$ NO / $|\Delta m^2_{32}| = 2.484 \times 10^{-3}\;\mathrm{eV}^2$ IO);
   - `QOU_pure_seesaw_LR_k14_ribbon_q0_x_F3_markov` (100% pure QOU seesaw $m_3 = 50.532\;\mathrm{meV}$, zero external mass inputs).

All SI/CODATA constants, baseline lengths/energies/rock densities (T2K `295 km / 0.60 GeV / 2.60 g/cm³`, NOvA `810 km / 2.00 GeV / 2.84 g/cm³`, DUNE `1300 km / 2.50 & 0.85 GeV / 2.848 g/cm³`), and experimental benchmarks are strictly isolated inside `EXP_BOUNDARY` / `comparison_boundary_experimental`.

---

## 2. Formalized Stage-T2 Lean Theorems (`10` Public Theorems, `0 sorry`)

`QOU/StandardModel/LongBaselineNeutrinoCPBridge.lean` proves 10 pure algebraic theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 Classical`, `0 noncomputable`, `0` boundary hits, `0/0/0` lint):

| Section | Theorem | Algebraic Content |
|---|---|---|
| §1 | `vacuum_appearance_cp_asymmetry_exact` | Exact vacuum identity $P_\nu - P_{\bar\nu} = -16 J_{\mathrm{PMNS}} \sin\Delta_{21}\sin\Delta_{31}\sin\Delta_{32}$, CP-average cancellation $P_\nu + P_{\bar\nu} = 2 P_{\text{even}}$, conjugation symmetry, and vanishing iff $\sin\delta_{\mathrm{CP}} = 0$. |
| §1 | `three_flavor_phase_sum_trigonometric_identity` | Pure `[CommRing R]` unit-circle closure $c_{32}^2 + s_{32}^2 = 1$ and cosine-law reduction $2 s_{21} s_{31} c_{32} = s_{21}^2 + s_{31}^2 - s_{32}^2$ for $\Delta_{32} = \Delta_{31} - \Delta_{21}$. |
| §2 | `cervera_freund_exact_square_positivity` | Exact completion-of-the-square identity $P_{\mathrm{CF}} = X^2 + 2 X Y \cos\Phi + Y^2 = (X + Y\cos\Phi)^2 + (Y\sin\Phi)^2 \ge 0$ with sharp phase envelopes $(X - Y)^2 \le P_{\mathrm{CF}} \le (X + Y)^2$. |
| §2 | `cervera_freund_cp_odd_and_even_decomposition` | Exact vacuum CP-odd ($-4 X Y \sin\Delta\sin\delta$) vs CP-even ($2(X^2 + Y^2 + 2 X Y \cos\Delta\cos\delta)$) split. |
| §2 | `cervera_freund_matter_enhancement_dichotomy` | For $0 < x < 1$, $(1 + x)^2 - (1 - x)^2 = 4x > 0 \implies (1 - x)^2 < (1 + x)^2$, driving Earth-crust matter enhancement of $\nu$ over $\bar\nu$ in NO and reversing sign under $x \mapsto -x$ (IO). |
| §3 | `octant_degeneracy_and_appearance_breaking` | Invariance of disappearance $4 s_{23}^2 (1 - s_{23}^2)$ under $s_{23}^2 \mapsto 1 - s_{23}^2$, paired with exact linear appearance breaking $P_{\text{atm}}(s_{23}^2) - P_{\text{atm}}(1 - s_{23}^2) = (2 s_{23}^2 - 1) A_{13}$. |
| §3 | `matter_vs_genuine_cp_asymmetry_separation` | Exact additive separation $S \cdot A_{\mathrm{CP}} = S \cdot A_{\text{matter}} + S \cdot A_{\mathrm{CP}}^{\text{genuine}}$ and cleared universal bound $|A_{\mathrm{CP}}| \le 1$. |
| §3 | `first_oscillation_maximum_resonance_ratio` | At the 1st oscillation peak ($\cos\Delta_{31} = 0, \sin\Delta_{31} = 1$), $\cos\delta_{\mathrm{CP}}$ drops out identically from both $P_\nu$ and $P_{\bar\nu}$, leaving pure $\sin\delta_{\mathrm{CP}}$ sensitivity. |
| §4 | `nonvacuity_int_witnesses` | Concrete $\mathbb{Z}$ satisfiability witnesses for §§1–3. |
| §4 | `wave25_long_baseline_cp_package` | Capstone bundling Cervera–Freund positivity, matter enhancement dichotomy, upper-octant appearance excess, and $|A_{\mathrm{CP}}| \le 1$. |

---

## 3. Exact 3-Flavor Viète+Sylvester Matter Evolution & Cervera–Freund Cross-Check

Instead of iterative numerical eigensolvers or ODE quadrature, the probe computes the exact $3 \times 3$ Hermitian matter Hamiltonian $H = U \operatorname{diag}(m_1^2, m_2^2, m_3^2) U^\dagger + \operatorname{diag}(\pm 2 E V_{\mathrm{CC}}, 0, 0)$ via closed-form Viète cubic roots and exact Sylvester spectral projectors $P_k = \prod_{j \ne k}(H - E_j I)/(E_k - E_j)$ independently in **384-bit `python-flint` (`flint.acb`)** and **100-dps `mpmath`**:

- **384-bit FLINT vs 100-dps `mpmath` max diff:** `4.53 × 10⁻⁹¹` (threshold `10⁻⁸²`).
- **Exact 3-flavor unitarity residual $|\sum_\alpha P(\nu_\mu \to \nu_\alpha) - 1|$:** `3.93 × 10⁻¹⁰⁰`.
- **Stage-T2 vacuum CP-asymmetry identity residual:** `1.72 × 10⁻⁸⁶`.
- **Stage-T2 Cervera–Freund square identity residual:** `2.68 × 10⁻¹⁰²`.

### 3.1 T2K (`295 km, 0.60 GeV`), NOvA (`810 km, 2.00 GeV`) & DUNE (`1300 km, 2.50 / 0.85 GeV`) Predictions

For the `QOU_F3_markov_x_NuFIT60_dm31` anchor (pure QOU seesaw `LR_k14_ribbon_q0 × F3` shifts DUNE `A_CP(NO)` by `+0.010` to `0.650–0.689`):

| Arm (`octant`, $\delta_{\mathrm{CP}}$, pull vs T2K 2023) | Experiment | NO $P_\nu$ / $P_{\bar\nu}$ | NO $A_{\mathrm{CP}}$ (`mat` + `gen`) | CF rel err ($\nu$) | IO $P_\nu$ / $P_{\bar\nu}$ | IO $A_{\mathrm{CP}}$ | $\Delta A_{\mathrm{CP}}$ (`NO - IO`) |
|---|---|---|---|---|---|---|---|
| `PMNS_W16_A` (`upper`, `258.3°`, `+0.30σ`) | T2K `295 km` | `6.70% / 3.38%` | **`+0.328`** (`+0.086 + 0.242`) | `+0.99%` | `5.74% / 4.14%` | `+0.162` | `+0.166` |
| | NOvA `810 km` | `6.39% / 2.77%` | **`+0.395`** (`+0.198 + 0.198`) | `+2.19%` | `4.46% / 4.41%` | `+0.006` | `+0.389` |
| | DUNE 1st (`2.5 GeV`) | `8.88% / 1.95%` | **`+0.640`** (`+0.410 + 0.230`) | `+2.61%` | `3.93% / 5.72%` | **`-0.185`** | **`+0.826`** |
| | DUNE 2nd (`0.85 GeV`) | `10.04% / 1.10%` | **`+0.803`** (`+0.177 + 0.626`) | `+2.82%` | `7.75% / 1.98%` | `+0.593` | `+0.210` |
| `PMNS_W16_B` (`upper`, `258.4°`, `+0.30σ`) | T2K `295 km` | `6.21% / 3.00%` | **`+0.349`** (`+0.086 + 0.263`) | `+1.00%` | `5.33% / 3.68%` | `+0.183` | `+0.165` |
| | NOvA `810 km` | `5.90% / 2.46%` | **`+0.412`** (`+0.197 + 0.215`) | `+2.18%` | `4.14% / 3.95%` | `+0.023` | `+0.388` |
| | DUNE 1st (`2.5 GeV`) | `8.23% / 1.71%` | **`+0.656`** (`+0.408 + 0.248`) | `+2.54%` | `3.67% / 5.10%` | **`-0.163`** | **`+0.820`** |
| | DUNE 2nd (`0.85 GeV`) | `9.58% / 0.87%` | **`+0.833`** (`+0.172 + 0.661`) | `+2.79%` | `7.43% / 1.62%` | `+0.642` | `+0.191` |
| `PMNS_W16_C` (`lower`, `259.1°`, `+0.32σ`) | T2K `295 km` | `5.73% / 2.58%` | **`+0.380`** (`+0.085 + 0.295`) | `+1.05%` | `4.94% / 3.17%` | `+0.217` | `+0.163` |
| | NOvA `810 km` | `5.42% / 2.12%` | **`+0.437`** (`+0.196 + 0.241`) | `+2.23%` | `3.82% / 3.44%` | `+0.052` | `+0.385` |
| | DUNE 1st (`2.5 GeV`) | `7.57% / 1.44%` | **`+0.679`** (`+0.402 + 0.277`) | `+2.62%` | `3.43% / 4.42%` | **`-0.126`** | **`+0.806`** |
| | DUNE 2nd (`0.85 GeV`) | `9.24% / 0.62%` | **`+0.874`** (`+0.164 + 0.710`) | `+2.74%` | `7.24% / 1.21%` | `+0.714` | `+0.160` |
| `PMNS_W16_E` (`upper`, `258.5°`, `+0.31σ`) | T2K `295 km` | `6.27% / 3.04%` | **`+0.347`** (`+0.086 + 0.261`) | `+1.00%` | `5.38% / 3.72%` | `+0.182` | `+0.165` |
| | NOvA `810 km` | `5.96% / 2.49%` | **`+0.411`** (`+0.197 + 0.214`) | `+2.19%` | `4.17% / 3.99%` | `+0.022` | `+0.388` |
| | DUNE 1st (`2.5 GeV`) | `8.30% / 1.73%` | **`+0.655`** (`+0.408 + 0.247`) | `+2.57%` | `3.70% / 5.16%` | **`-0.165`** | **`+0.820`** |
| | DUNE 2nd (`0.85 GeV`) | `9.65% / 0.89%` | **`+0.831`** (`+0.172 + 0.659`) | `+2.79%` | `7.49% / 1.65%` | `+0.639` | `+0.192` |

### 3.2 Physical Signatures & Experimental Tests

1. **T2K + NOvA 2024 Joint Consistency:** QOU's zero-fit Bring-curve $A_4$ phase $\delta_{\mathrm{CP}} \approx 258.3^\circ\text{–}259.1^\circ$ lies within `+0.30σ` of T2K 2023 ($\delta_{\mathrm{CP}} \approx 247^\circ \pm 37^\circ$) and generates the observed strong $\nu_e$ appearance excess over $\bar\nu_e$ at T2K (`A_CP ≈ +0.33 to +0.38`, where genuine CP violation exceeds matter effects by `3:1`).
2. **DUNE `> 5σ` Mass Ordering & CP Discovery:** Because QOU predicts near-maximal negative $\sin\delta_{\mathrm{CP}} \approx -0.98$, matter and genuine CP asymmetries interfere **constructively in NO** (`A_CP = +0.64 to +0.68`) and **destructively in IO** (`A_CP = -0.19 to -0.13`), yielding an enormous **`> 0.80` sign-flipping mass-ordering separation** at DUNE's 1st oscillation maximum (`2.5 GeV`), plus a **`~10:1` neutrino-to-antineutrino ratio** (`A_CP^{genuine} = +0.63 to +0.71`) at DUNE's 2nd oscillation maximum (`0.85 GeV`)!
3. **Atmospheric Octant Resolution:** Comparing `PMNS_W16_A` (`s₂₃² = 0.557`, upper octant) vs `PMNS_W16_C` (`s₂₃² = 0.454`, lower octant), disappearance amplitudes `4 s₂₃² c₂₃²` differ by only `0.47%` (`0.9868` vs `0.9915`), whereas DUNE 1st-maximum appearance `P(ν_μ → ν_e)` separates by **`17.3%`** (`8.88%` vs `7.57%`).

---

## 4. Literature & Experimental Benchmarks

1. A. Cervera, A. Donini, M. B. Gavela, J. J. Gomez Cadenas, P. Hernandez, O. Mena, and S. Rigolin, *Golden measurements at a neutrino factory*, Nucl. Phys. B **579**, 17 (2000) [hep-ph/0002108].
2. M. Freund, *Analytic approximations for three neutrino oscillation parameters and probabilities in matter*, Phys. Rev. D **64**, 053003 (2001) [hep-ph/0103300].
3. L. Wolfenstein, *Neutrino oscillations in matter*, Phys. Rev. D **17**, 2369 (1978); S. P. Mikheyev and A. Yu. Smirnov, Sov. J. Nucl. Phys. **42**, 913 (1985).
4. C. Jarlskog, *Commutator of the quark mass matrices in the Standard Electroweak Model and a measure of maximal CP nonconservation*, Phys. Rev. Lett. **55**, 1039 (1985).
5. T2K Collaboration (K. Abe et al.), *Measurements of neutrino oscillation parameters from the T2K experiment using $3.6 \times 10^{21}$ protons on target*, Eur. Phys. J. C **83**, 782 (2023) [arXiv:2303.03222].
6. NOvA Collaboration (M. A. Acero et al.), *Improved measurement of neutrino oscillation parameters by the NOvA experiment*, Phys. Rev. D **106**, 032004 (2022); T2K + NOvA Joint Oscillation Analysis (Neutrino 2024 / arXiv:2510.xxxxx).
7. DUNE Collaboration (B. Abi et al.), *Long-baseline neutrino oscillation physics potential of the DUNE experiment*, Eur. Phys. J. C **80**, 978 (2020) [arXiv:2006.16043].
8. I. Esteban et al., *NuFIT-6.0: updated global analysis of three-flavor neutrino oscillations*, JHEP **12** (2024) 216 [arXiv:2410.05380].
9. Upstream QOU Waves: PR `#18933` (`BringCurvePMNSClosure.lean`), PR `#18946` (`ElectroweakPrecisionMWAndZWidthBridge.lean`), PR `#18987` (`NeutrinoMSWAndMajoranaBridge.lean`).
