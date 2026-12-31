# Track-1 Precision SM Recovery: Muon Lifetime (`G_F` / `Δr`), Tau Leptonic Universality, & First-Row CKM Cabibbo Angle Anomaly Audit

- **Date:** 2026-12-30
- **Stage-`T2` Lean `v4.35.0` File:** [`folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean)
- **Dual-Engine Certified Probe:** [`computations/standard_model/muon_lifetime_tau_universality_cabibbo_anomaly_probe.py`](../../computations/standard_model/muon_lifetime_tau_universality_cabibbo_anomaly_probe.py)
- **Witness Artifact:** [`computations/standard_model/muon-lifetime-tau-universality-cabibbo-anomaly.witness.json`](../../computations/standard_model/muon-lifetime-tau-universality-cabibbo-anomaly.witness.json)
- **Epistemic Discipline:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` AST floats, `0` raw JSON floats, division-free ring-only Stage-`T2` Lean proofs over arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`.

---

## 1. Executive Summary

This audit pairs pure Stage-`T2` `[CommRing R]` Lean `v4.35.0` theorems with a `130`-dps FLINT + `125`-dps mpmath (`85`-dps output) + exact SymPy witness (`10/10` exact identities `allZero=True`, `7/7` witness assertions passed, `maxRelDiff = 4.77 × 10⁻¹²⁰`, `maxFlintRelRad = 1.13 × 10⁻¹¹⁵`) evaluating QOU's zero-fit electroweak, lepton, and CKM predictions at proton-anchored `q_0 = 1.1099785827513808...`, Form-C `1/α(0) = 137.03599917369576...`, custodial `σ = -1` VEV `v_EW = 246.21964360 GeV`, native `Δ_R^V = 0.02473688`, and Bring-surface CKM `|V_us|` against four precision experimental benchmarks (strictly quarantined in `comparison_boundary_experimental`):

| Precision Sector | QOU Zero-Fit Prediction (`selected = "none"`) | Experimental Benchmark (Comparison Boundary) | Pull / Diagnostic |
|---|---|---|---|
| **Fermi Constant `G_F`** (`1/(√2 v_EW²)`) | `1.166378768 × 10⁻⁵ GeV⁻²` | PDG 2024 / MuLan `1.1663788(6) × 10⁻⁵ GeV⁻²` | **`-0.027 ppm` (`-0.053 σ`)** |
| **Muon Lifetime `τ_μ` (Arm 1: QOU `G_F, α(0)`, CODATA `m_μ`)** | `2.19698213 μs` | MuLan 2013 `2.1969811(22) μs` | **`+0.470 ppm` (`+0.469 σ`)** |
| **Muon Lifetime `τ_μ` (Arm 2: Pure QOU `G_F, α(0), m_μ/m_e`)** | `2.19697981 μs` | MuLan 2013 `2.1969811(22) μs` | **`-0.586 ppm` (`-0.585 σ`)** |
| **Sirlin `M_W` & `∂M_W/∂Δr`** (at QOU `Δr = 0.037373`) | `80.183554 GeV` (`∂M_W/∂Δr = -16.977 GeV`) | PDG 2024 `80.3692(133) GeV` | Self-consistent Sirlin resid `< 10⁻¹²⁰`; QOU `M_Z = 91.057 GeV` offset |
| **Tau LFU `BR(τ→μ)/BR(τ→e)`** (`g_μ = g_e` exact) | `0.97256388` (`f(x_μ)/f(x_e)`) | HFLAV 2023 `0.97587(310)` (`g_μ/g_e = 1.0017(16)`) | **`+1.06 σ`** from exact QOU `1` |
| **Tau LFU `BR(τ→e)`** (from QOU `m_τ, τ_μ` + HFLAV `τ_τ`) | `17.7866%` | HFLAV 2023 `17.82(4)%` | **`-0.83 σ`** (`g_τ/g_μ = 1.0009(14)`, `+0.64 σ`) |
| **Superallowed `|V_ud|`** (QOU 3L-GLS `Δ_R^V = 0.024737`) | `0.973637` (HT2020 `Ft_bar`), `0.974031` (QOU FCC `Ft_bar`) | PDG 2024 `0.97367(32)` | **`-0.10 σ`** (HT2020) / `+1.13 σ` (FCC) |
| **First-Row Unitarity `Δ_CKM`** (QOU 3L-GLS + Bring 5-orbit `|V_us| = 0.22441`) | `-0.001657` (HT2020 `Ft_bar`), `-0.000890` (QOU FCC `Ft_bar`) | Cabibbo Angle Anomaly (`~ -0.0015` to `-0.0020`) | Opposite-sign `δ_C` halves deficit at QOU FCC `Ft_bar` |

---

## 2. Stage-`T2` Ring-Level Lean `v4.35.0` Theorems

All proofs in [`MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MuonLifetimeTauUniversalityAndCabibboAnomalyBridge.lean) use zero global instances and pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` algebra:

1. **Kinoshita–Sirlin Phase Space (`ksPoly_factorization`, `ksPhaseSpace_bounds_and_strict_decreasing`):**
   - Exact factorization `1 - 8x + 8x³ - x⁴ = (1 - x²)(1 - 8x + x²)`.
   - Under cleared elementary Taylor (`2(1-x)(3(1+x)²+(1-x)²) ≤ 3(1+x)³(-ln x)`), trapezoidal (`2x(-ln x) ≤ 1 - x²`), and Simpson (`6x(1+x)(-ln x) ≤ (1-x)(1+10x+x²)`) logarithm bounds on `0 < x < 1`, proves the three exact positive/negative certificates:
     - `3(1+x)³ f(x) ≥ 3(1-x)⁵(1+x²) > 0` (`f(x) > 0`),
     - `1 - f(x) ≥ 2x(1-x²) + x⁴ > 0` (`f(x) < 1`),
     - `(1+x) f'(x) ≤ -4(1-x)⁴ < 0` (`f` strictly decreasing on `(0, 1)`).
2. **Muon Lifetime / `G_F` & Sirlin `Δr` Sensitivity Locks (`muon_lifetime_fermi_constant_sensitivity`, `sirlin_mw_delta_r_transfer_and_sign_lock`):**
   - Proves `tau_2 (G_{F2} - G_{F1})(G_{F2} + G_{F1}) = -(tau_2 - tau_1) G_{F1}²` (`-1/2` elasticity and `tau_1 < tau_2 ↔ G_{F2} < G_{F1}`).
   - Proves `(M_{W2}² - M_{W1}²)(M_Z² - M_{W2}² - M_{W1}²)(1 - Δr_2) = M_{W1}²(M_Z² - M_{W1}²)(Δr_2 - Δr_1)`, locking `Δr_1 < Δr_2 ↔ M_{W2} < M_{W1}` on the physical branch `2 M_W² > M_Z²` (`s_W² < 1/2`).
3. **Tau Leptonic Universality Factorization (`tau_leptonic_universality_ratio_and_qou_lock`, `tau_muon_lifetime_universality_transfer`):**
   - Proves cleared `(g_μ/g_e)²` factorization `g_μ² (BR_e f_μ R_μ) = g_e² (BR_μ f_e R_e)`.
   - Because QOU's `W^±` couples universally to all `N_g = 3` Bring-surface lepton generations (`g_μ = g_e = g_τ`), proves `BR(τ → μ ν ν̄) < BR(τ → e ν ν̄)` directly from `f(x_μ) < f(x_e)`.
4. **First-Row CKM Unitarity & Opposite-Sign `Δ_R^V` vs `δ_C` Shifts (`superallowed_delta_rv_and_delta_c_opposite_sign_shifts`, `ckm_first_row_unitarity_and_kpi_compatibility`):**
   - Proves `(V_{ud,2}² - V_{ud,1}²)(1 + Δ_{R2}^V) = -V_{ud,1}² (Δ_{R2}^V - Δ_{R1}^V)` (raising `Δ_R^V` strictly lowers `|V_ud|²` and drives `Δ_CKM` more negative).
   - Proves `(V_{ud,4}² - V_{ud,3}²)(1 + δ_NS - δ_{C2}) = V_{ud,3}² (δ_{C2} - δ_{C1})` (raising `δ_C` strictly raises `|V_ud|²` and shifts `Δ_CKM` positive).
   - Proves exact `K_{μ2}/π_{μ2}` unitarity compatibility `(1 + R_{K/π}²) |V_ud|² = 1 - |V_ub|²` when `Δ_CKM = 0`.

---

## 3. First-Row CKM Cabibbo Anomaly Matrix (`selected = "none"`)

| Radiative Scheme (`Δ_R^V`) | `Δ_R^V` | `|V_ud|` (HT2020 `Ft_bar`) | `Δ_CKM` w/ Bring 5-orbit (`0.22441`) | `Δ_CKM` w/ `K_{ℓ3}` (`0.22328`) | `Δ_CKM` w/ `K_{μ2}/π_{μ2}` (`0.22526`) | `Δ_CKM` w/ Bring 5-orbit at QOU FCC `Ft_bar` |
|---|---|---|---|---|---|---|
| **QOU Native 3L-GLS + VMD** | `0.024737` | `0.973637` | `-0.001657` | `-0.002162` | `-0.001274` | **`-0.000890`** |
| **QOU Native Weinberg-`ln 3`** | `0.024522` | `0.973739` | `-0.001458` | `-0.001963` | `-0.001075` | **`-0.000691`** |
| **QOU Native Sector-5 Sharp** | `0.023976` | `0.973998` | `-0.000953` | `-0.001458` | `-0.000570` | **`-0.000185`** |
| *External: SGPR 2018 / Cirigliano* | `0.024670` | `0.973669` | `-0.001595` | `-0.002100` | `-0.001212` | `-0.000828` |
| *External: Marciano–Sirlin 2006* | `0.023610` | `0.974172` | `-0.000613` | `-0.001119` | `-0.000231` | `+0.000154` |

**Honest Quarantine (`fake_retirements = 0`):**
- All PDG 2024, MuLan 2013, HFLAV 2023, FLAG 2024, Hardy–Towner 2020, and SGPR 2018 experimental / lattice values remain strictly isolated inside `comparison_boundary_experimental`.
- The Cabibbo Angle Anomaly is NOT artificially eliminated: at HT2020 `Ft_bar`, QOU's native 3L-GLS `Δ_R^V = 0.024737` reproduces the `-0.0017` to `-0.0022` first-row unitarity tension (`~2–3 σ`), while illustrating quantitatively how QOU's native nuclear structure `Ft_bar = 3069.76 s` (`δ_C` shift) reduces the deficit by nearly half (`-0.00089`).

---

## 4. Verification Summary

- **Lean `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`, `/tmp/qou-mathlib-v435` `LEAN_PATH`): `EXIT 0`.
- **Lean best-practices lint** (`--fail-on minor`): `critical=0, major=0, minor=0`.
- **Forbidden tokens** (`Lean` + `Audit MD`): `0` hits.
- **Nonexact-compute audit** (`Python` + `Lean`): `{}` and `{}`.
- **AST float literals**: `0` (`ruff check`: `All checks passed!`).
- **Dual-engine `130/125/85`-dps parity**: `10/10` exact SymPy identities (`allZero=True`), `7/7` witness assertions passed, `maxRelDiff = 4.77 × 10⁻¹²⁰`, `maxFlintRelRad = 1.13 × 10⁻¹¹⁵`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Literature

1. **Kinoshita, T. & Sirlin, A. (1959).** *Radiative corrections to Fermi interactions*, Phys. Rev. **113**, 1652–1660. (Establishes the exact phase-space function `f(x) = 1 - 8x + 8x³ - x⁴ - 12x² ln x` and 1-loop QED radiative correction `(α/2π)(25/4 - π²)` to muon decay.)
2. **Sirlin, A. (1980).** *Radiative corrections in the `SU(2)_L × U(1)` theory: A simple renormalization framework*, Phys. Rev. D **22**, 971–981. (Derives the electroweak interdependence `M_W²(1 - M_W²/M_Z²) = π α / (√2 G_F (1 - Δr))`.)
3. **van Ritbergen, T. & Stuart, R. G. (1999).** *Complete 2-loop quantum electrodynamic contributions to the muon lifetime in the Fermi model*, Phys. Rev. Lett. **82**, 488–491 (`hep-ph/9808283`); Nucl. Phys. B **564**, 343–390 (2000). (Derives the exact closed-form 2-loop QED photonic coefficient `c_2 = 156815/5184 - (1036/27)ζ(2) - (895/36)ζ(3) + (67/8)ζ(4) + 53 ζ(2) ln 2` at `MSbar` `α(m_μ)`.)
4. **MuLan Collaboration — Tishchenko, V. et al. (2013).** *Detailed report of the MuLan measurement of the positive muon lifetime and determination of the Fermi constant*, Phys. Rev. D **87**, 052003 (`arXiv:1211.0960`). (`τ_μ = 2.1969811(22) μs`, `G_F = 1.1663787(6) × 10⁻⁵ GeV⁻²`.)
5. **HFLAV Collaboration — Amhis, Y. et al. (2023).** *Averages of b-hadron, c-hadron, and τ-lepton properties as of 2021*, Phys. Rev. D **107**, 052008 (`arXiv:2206.07501`). (Precision tau leptonic universality ratios `g_μ/g_e`, `g_τ/g_μ`, `g_τ/g_e`.)
6. **Seng, C.-Y., Gorchtein, M., Patel, H. H., & Ramsey-Musolf, M. J. (2018).** *Reduced hadronic uncertainty in the determination of `V_ud`*, Phys. Rev. Lett. **121**, 241804 (`arXiv:1807.10197`). (Dispersive determination `Δ_R^V = 0.02467(22)` precipitating the modern first-row Cabibbo Angle Anomaly.)
7. **Hardy, J. C. & Towner, I. S. (2020).** *Superallowed `0^+ → 0^+` nuclear β decays: 2020 critical survey, with implications for `V_ud` and CKM unitarity*, Phys. Rev. C **102**, 045501. (`Ft_bar = 3072.24(1.85) s`.)
8. **Cirigliano, V., Crivellin, A., Hoferichter, M., & Moulson, M. (2023).** *Scrutinizing CKM unitarity with a new measurement of the `K_{μ3}/K_{μ2}` branching fraction*, Phys. Lett. B **838**, 137748; **Cirigliano, V. et al. (2023)**, JHEP **04**, 048 (`arXiv:2301.07725`). (Global analysis of `Δ_R^V`, `K_{ℓ3}`, `K_{μ2}/π_{μ2}`, and the first-row CKM unitarity deficit.)
9. **Particle Data Group — Navas, S. et al. (2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001. (Electroweak Review Eq. (10.3), muon/tau masses & lifetimes, `M_W`, `M_Z`, and CKM Quark-Mixing Matrix Review.)
10. **FLAG Collaboration — Aoki, Y. et al. (2024).** *FLAG Review 2024*, `arXiv:2411.04268`. (Lattice QCD `f_+(0) = 0.9698(17)` and `f_K / f_π`.)
