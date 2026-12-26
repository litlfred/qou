# Wave-28 Audit: Zero-Fit Neutrinoless Double-Beta Decay ($0\nu\beta\beta$), KATRIN $m_\beta$, and Cosmological $\Sigma m_\nu$ Bridge

**Date:** 2026-12-24
**Branch:** `antigravity/ew-wave28-neutrinoless-double-beta-and-majorana-bounds`
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinolessDoubleBetaAndMajoranaBoundsBridge.lean`
**Probe & Witness:**
- `computations/standard_model/neutrinoless_double_beta_and_majorana_bounds_probe.py`
- `computations/standard_model/neutrinoless-double-beta-and-majorana-bounds-bridge.witness.json`

## 1. Executive Summary

Wave-28 establishes a zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) algebraic and 110/85-dps certified bridge fusing QOU's derived Type-I Seesaw and $F_3$ Markov neutrino mass-squared splittings, all 7 QOU Bring-curve PMNS arms (`PMNS_W16_A`–`G`), and `#18978` electron mass $m_e$ across the three complementary neutrino-mass observables: neutrinoless double-beta decay ($|m_{\beta\beta}|$), endpoint kinematics (KATRIN $m_\beta$), and cosmology ($\Sigma m_\nu$):

1. **Exact Universal Observable Hierarchy & SOS Variance Identity:**
   - For any PMNS first-row weights $w_i = |U_{ei}|^2 > 0$ ($w_1 + w_2 + w_3 = 1$), the squared difference $m_\beta^2 - |m_{\beta\beta}|_{\max}^2 = w_1 w_2 (m_1 - m_2)^2 + w_1 w_3 (m_1 - m_3)^2 + w_2 w_3 (m_2 - m_3)^2 \ge 0$ is an exact sum of squares, enforcing $m_{\min} \le |m_{\beta\beta}|_{\max} \le m_\beta \le m_{\max} \le \Sigma m_\nu$ across all 14 arm–anchor combinations (`0` defect).
2. **Inverted-Ordering Non-Vanishing Majorana Floor & Normal-Ordering $m_1 = 0$ Envelope:**
   - Because all 7 QOU PMNS arms satisfy solar LMA dominance $w_1 - w_2 - w_3 = c_{13}^2 \cos(2\theta_{12}) - s_{13}^2 \in [0.2901, 0.3756] > 0$, Inverted Ordering ($m_3 = 0$) admits a strictly positive phase-independent floor $|m_{\beta\beta}|_{\min}^{\mathrm{IO}} \in [15.31, 19.60]\;\mathrm{meV}$ (up to $|m_{\beta\beta}|_{\max}^{\mathrm{IO}} \approx 48.9\;\mathrm{meV}$), proving $|m_{\beta\beta}|$ CANNOT vanish for ANY Majorana phases $(\alpha_{21}, \alpha_{31})$.
   - In Normal Ordering ($m_1 = 0$), all 7 QOU PMNS arms satisfy $w_2 m_2 > w_3 m_3$, giving a strictly positive envelope $|m_{\beta\beta}| \in [1.39, 4.05]\;\mathrm{meV}$, KATRIN $m_\beta \in [8.74, 9.11]\;\mathrm{meV}$ (`~50×` below KATRIN 2024 `< 0.45 eV`), and $\Sigma m_\nu = 59.27\;\mathrm{meV}$ (pure QOU seesaw, clearing DESI `< 72 meV` and Planck `< 120 meV`, strictly below $\Sigma m_\nu^{\mathrm{IO}} = 100.30\;\mathrm{meV}$).
3. **Exact $0\nu\beta\beta$ Half-Life Windows & Isotope-Ratio Cancellation:**
   - Certifies $T_{1/2}^{0\nu} = m_e^2 / (G_{0\nu} g_A^4 |M_{0\nu}|^2 |m_{\beta\beta}|^2)$ across $^{76}\mathrm{Ge}$ (`LEGEND-1000`), $^{136}\mathrm{Xe}$ (`KamLAND-Zen 800` / `nEXO`), $^{130}\mathrm{Te}$ (`CUORE`), and $^{100}\mathrm{Mo}$ (`CUPID`) with exact $|m_{\beta\beta}|$-free and $m_e$-free isotope-ratio invariance $T_{1/2}(A) G_{0\nu}(A) |M_{0\nu}(A)|^2 = \mathrm{const}$ (`< 1e-105`).
   - Next-generation ton-scale experiments (`LEGEND-1000`: $1.3 \times 10^{28}\;\mathrm{yr}$, `nEXO`: $1.35 \times 10^{28}\;\mathrm{yr}$, `CUPID`: $1.4 \times 10^{27}\;\mathrm{yr}$) completely cover the QOU Inverted-Ordering floor (`7.11e27 yr` Ge, `2.05e27 yr` Xe, `1.06e27 yr` Mo at representative NME), while `KamLAND-Zen 800` (`> 3.8e26 yr`) already probes the upper IO edge (`3.20e26 yr`) and remains fully consistent with QOU Normal Ordering (`5.60e28–3.83e29 yr`).

## 2. Stage-T2 Lean Formalization (`NeutrinolessDoubleBetaAndMajoranaBoundsBridge.lean`)

All 6 theorems are formalized over an arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms, `0 Field`, `0 Matrix`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, and `0 deriv`:

| Theorem | Algebraic Content Proved |
| :--- | :--- |
| `pmns_first_row_unitarity_cauchy_schwarz_and_mass_hierarchy` | Exact SOS identity `m_β² - m_bb_max² = w₁w₂(m₁-m₂)² + w₁w₃(m₁-m₃)² + w₂w₃(m₂-m₃)²` and complete chain `m_min ≤ |m_ββ|_max ≤ m_β ≤ m_max ≤ Σm_ν` |
| `inverted_ordering_majorana_nonvanishing_floor_theorem` | Exact `w₁ + w₂ + w₃ = 1`, LMA excess `w₁ - w₂ - w₃ = c₁₃²(c₁₂² - s₁₂²) - s₁₃² > 0`, and strict IO non-vanishing floor `0 < w₁ m₁ - w₂ m₂ - w₃ m₃` |
| `normal_ordering_hierarchical_m1_zero_envelope_and_positivity` | Exact `m₁ = 0` sandwich `(w₂m₂ - w₃m₃)² ≤ |m_ββ|² ≤ (w₂m₂ + w₃m₃)²` and strict positivity when `w₃ m₃ < w₂ m₂` |
| `double_beta_half_life_isotope_ratio_cancellation_and_scaling` | Exact `|m_ββ|`-free/`m_e`-free isotope-ratio lock `T₁ G₁ M₁² = T₂ G₂ M₂²`, inverse-square `T_hi m_hi² = T_lo m_lo²`, `0 < T_hi < T_lo`, and exact `4×` halving law |
| `no_vs_io_cosmological_sum_ordering_theorem` | From `2 dm21 < dm31`, proves `m2_NO < m1_IO`, `m3_NO = m2_IO`, and strict cosmological separation `Σm_ν(NO) < Σm_ν(IO)` |
| `quasi_degenerate_limit_collapse_theorem` | At `m₁ = m₂ = m₃ = m₀`, proves exact variance collapse `|m_ββ|_max = m_β = m₀` and `3 m_β = Σm_ν` |

## 3. Certified 110/85-dps Numerical Results

### 3.1 Minimal-Mass Spectra & Majorana Envelopes Across All 7 QOU PMNS Arms (Pure QOU Seesaw Anchor, `selected = "none"`)

- **NO ($m_1 = 0$):** $m_2 = 8.7388\;\mathrm{meV}$, $m_3 = 50.5324\;\mathrm{meV}$, $\Sigma m_\nu^{\mathrm{NO}} = 59.2712\;\mathrm{meV}$
- **IO ($m_3 = 0$):** $m_1 = 49.7710\;\mathrm{meV}$, $m_2 = 50.5324\;\mathrm{meV}$, $\Sigma m_\nu^{\mathrm{IO}} = 100.3034\;\mathrm{meV}$

| QOU PMNS Arm | $w_1 - w_2 - w_3$ | NO $[|m_{\beta\beta}|_{\min}, |m_{\beta\beta}|_{\max}]$ (meV) | NO $m_\beta$ (meV) | IO $[|m_{\beta\beta}|_{\min}, |m_{\beta\beta}|_{\max}]$ (meV) | IO $m_\beta$ (meV) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| `PMNS_W16_A` | `0.37012` | `[1.4141, 3.6956]` | `8.9427` | `[19.322, 48.870]` | `49.432` |
| `PMNS_W16_B` | `0.37205` | `[1.4473, 3.6579]` | `8.8408` | `[19.383, 48.904]` | `49.449` |
| `PMNS_W16_C` | `0.37555` | `[1.3875, 3.6739]` | `8.9376` | `[19.597, 48.865]` | `49.429` |
| `PMNS_W16_D` | `0.37556` | `[1.3910, 3.6713]` | `8.9293` | `[19.594, 48.868]` | `49.430` |
| `PMNS_W16_E` | `0.37201` | `[1.4336, 3.6678]` | `8.8736` | `[19.393, 48.892]` | `49.443` |
| `PMNS_W16_F` | `0.29010` | `[1.7637, 4.0453]` | `9.1119` | `[15.309, 48.900]` | `49.463` |
| `PMNS_W16_G` | `0.37396` | `[1.4814, 3.6196]` | `8.7357` | `[19.443, 48.940]` | `49.467` |

### 3.2 $0\nu\beta\beta$ Half-Life Windows (Arm A, Pure QOU Seesaw, Representative NME, $g_A = 1.27$)

| Isotope | Experiment | $G_{0\nu}$ ($10^{-15}\;\mathrm{yr}^{-1}$) | $M_{\mathrm{rep}}$ | NO $T_{1/2}$ ($|m_{\beta\beta}|_{\max}\text{–}|m_{\beta\beta}|_{\min}$) | IO $T_{1/2}$ ($|m_{\beta\beta}|_{\max}\text{–}|m_{\beta\beta}|_{\min}$) | Experimental Reach |
| :--- | :--- | :---: | :---: | :---: | :---: | :--- |
| $^{76}\mathrm{Ge}$ | `LEGEND-1000` | `2.363` | `4.0` | `1.94e29 – 1.33e30 yr` | `1.11e27 – 7.11e27 yr` | `1.3e28 yr` (clears IO) |
| $^{136}\mathrm{Xe}$ | `KamLAND-Zen / nEXO` | `14.58` | `3.0` | `5.60e28 – 3.83e29 yr` | `3.20e26 – 2.05e27 yr` | `> 3.8e26` / `1.35e28 yr` |
| $^{130}\mathrm{Te}$ | `CUORE` | `14.22` | `3.5` | `4.22e28 – 2.88e29 yr` | `2.41e26 – 1.54e27 yr` | `> 3.8e25 yr` |
| $^{100}\mathrm{Mo}$ | `CUPID` | `15.92` | `4.0` | `2.89e28 – 1.97e29 yr` | `1.65e26 – 1.06e27 yr` | `1.4e27 yr` (clears IO) |

**Independent Verification Metrics:**
- `flint.arb` (115 dps) vs `mpmath` (110 dps) across all 97 observables: `max_rel_diff = 4.42 × 10⁻¹¹⁰`, `max_flint_rel_radius = 8.15 × 10⁻¹¹⁵`.
- SymPy Stage-T2 polynomial defects: `0 / 10`.
- Probe runtime: `~0.7 s`, `6 / 6` assertions PASS.

## 4. References

1. **Kotila, J. & Iachello, F.** (2012), *Phase-space factors for double-$\beta$ decay*, Phys. Rev. C **85**, 034316.
2. **Agostini, M., Benato, G., Detwiler, J. A., Menéndez, J., & Vissani, F.** (2023), *Toward the discovery of matter creation with neutrinoless $\beta\beta$ decay*, Rev. Mod. Phys. **95**, 025002.
3. **KamLAND-Zen Collaboration (Abe, S. et al.)** (2024), *Search for Majorana Neutrinos with the Complete KamLAND-Zen Dataset*, arXiv:2406.11438 (`T_{1/2} > 3.8 × 10²⁶ yr`, `|m_{ββ}| < 28–122 meV`).
4. **KATRIN Collaboration (Aker, M. et al.)** (2024), *Direct neutrino-mass measurement based on 259 days of KATRIN data*, Science / arXiv:2406.13516 (`m_β < 0.45 eV`, 90% CL).
5. **DESI Collaboration (Adame, A. G. et al.)** (2024), *DESI 2024 VI: Cosmological Constraints from the Measurements of Baryon Acoustic Oscillations*, arXiv:2404.03002 (`Σm_ν < 72 meV`, 95% CL).
6. **Planck Collaboration** (2020), *Planck 2018 results. VI. Cosmological parameters*, A&A **641**, A6 (`Σm_ν < 120 meV`, 95% CL).
