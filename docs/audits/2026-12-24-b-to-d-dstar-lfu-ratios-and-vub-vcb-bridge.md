# Audit: Gap #9 Wave-18 — Semileptonic $B \to D^{(*)} \ell \bar\nu_\ell$ Lepton-Flavor Universality Ratios $R(D)$ & $R(D^*)$, Blanke–Crivellin–Nierste $R(\Lambda_c)$ Sum Rule (`#18997`) & Exclusive $|V_{ub}|/|V_{cb}|$ Bridge

- **Date:** 2026-12-24
- **Branch:** `antigravity/gap9-wave18-b-to-d-dstar-lfu-ratios-and-vub-vcb`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BToDDstarLFURatiosAndVubVcbBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, 13 theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/b_to_d_dstar_lfu_ratios_and_vub_vcb_probe.py` (115-dps `flint.arb`/`flint.acb.integral` + `mpmath` cross-check, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/b-to-d-dstar-lfu-ratios-and-vub-vcb-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 6 Merged QOU Witnesses

Wave-18 unites six merged zero-fit QOU witnesses (proton anchor, `fitted_parameters = 0`, `selected = "none"`):

1. **Master Atlas (`master-atlas-80dps.witness.json`):** Proton anchor $q_0$, $m_e$, $m_\mu / m_e$.
2. **`#18926` (`muon-lepton-radiative-bridge.witness.json`):** QOU Koide $m_\tau / m_e \implies m_\tau = 1776.96937\;\mathrm{MeV}$ (matching `#18997` to relative diff `< 10⁻⁸⁴`).
3. **`#18997` (`heavy-baryon-hqet-rlambdac-bridge.witness.json`):** Zero-fit diquark-factorized $R(\Lambda_c) = 0.32174$ (vs $e$) & $0.32281$ (vs $\mu$, `-0.30σ` vs SM `0.324(4)`), $\alpha_s(m_b)$, $\alpha_s(m_c)$, $m_b^{\mathrm{2loop}}$, $m_c^{\mathrm{2loop}}$.
4. **Wave-9 (`heavy-meson-leptonic-hqet-bridge.witness.json`):** Exact partial-fraction closed-form dipole Isgur–Wise $R(D), R(D^*)$ cross-check.
5. **`#19059` (`b-meson-sin2beta-and-unitarity-triangle-bridge.witness.json`):** Unitarity-Triangle side $R_u$ & $(\bar\rho, \bar\eta)$ across all 6 QOU CKM arms.
6. **Wave-18 Bring-Curve CKM (`bring-curve-cp-and-heavy-quark-bridge.witness.json`):** Exact 85-dps moduli $|V_{ud}|, |V_{ub}|, |V_{cb}|, |V_{td}|$ across all 6 QOU CKM arms.

### Headline Results

- **Rigorous `flint.acb.integral` Certification ($w = 1 + t^2$ analytic regularization):**
  - Maximum Arb ball radius across all 24 differential recoil integrals: **`1.394 × 10⁻¹⁰⁰`**.
  - Domain-split additivity $|I([0, t_{\max}]) - (I([0, t_{\max}/2]) + I([t_{\max}/2, t_{\max}]))| \le \mathbf{1.75 \times 10^{-114}}$.
  - Arm A (`iw_dipole`) massless $R(D), R(D^*)$ match merged Wave-9's exact partial-fraction closed form to **`3.24 × 10⁻¹¹⁷`** (all 85 serialized digits identical!).
  - Independent 115-dps `mpmath` CLN integrand cross-check matches `flint.acb` to **`2.38 × 10⁻⁸⁵`**.
- **Exact Phase-Space Ordering $0 < R(D^*) < R(D) < 1$ & Multi-Arm LFU Comparison (`selected = "none"`):**
  - **Arm A (Zero-Fit Dipole IW $\xi(w) = (2/(w+1))^2$):** $R(D) = 0.29155$ (`-1.61σ` SM), $R(D^*) = 0.24672$ (`-1.46σ` SM), $F_L(D^*) = 0.4474$, $P_\tau(D^*) = -0.5219$.
  - **Arm B (Zero-Fit QOU NLO-QCD + $\bar\Lambda/(2 m_Q)$ HQET — `0` fitted parameters!):** Using QOU's own $\alpha_s(\sqrt{m_b m_c})$ and $\bar\Lambda = M_B - m_b^{\mathrm{2loop}} = 601.17\;\mathrm{MeV}$ gives $R_1(1) = 1.303$, $R_2(1) = 0.839$, $R_0(1) = 1.178$, lifting $R(D) = \mathbf{0.30349}$ (`+1.37σ` SM), $R(D^*) = \mathbf{0.24755}$ (`-1.29σ` SM), $F_L(D^*) = \mathbf{0.4642}$ (right on SM `0.46(4)`), and $P_\tau(D^*) = \mathbf{-0.4922}$ (right on SM `-0.497(13)`!).
  - **Arm C (CLN 1998 HFLAV 2023–2024 benchmark + QOU Koide $m_\tau$):** $R(D) = \mathbf{0.30197}$ (**`+0.992σ`** vs HFLAV 2024 SM `0.298(4)`, `-1.54σ` vs HFLAV exp `0.342(26)`), $R(D^*) = \mathbf{0.25143}$ (**`-0.514σ`** vs HFLAV 2024 SM `0.254(5)`, `-2.96σ` vs HFLAV exp `0.287(12)`), $F_L(D^*) = 0.4548$, $P_\tau(D^*) = -0.5043$.
- **Blanke–Crivellin–Nierste (BCN 2019) $R(\Lambda_c)$ Sum-Rule Lock to `#18997`:**
  - Across all 3 arms, the convex bracket $\min(r_D, r_{D^*}) \le r_{\Lambda_c} \le \max(r_D, r_{D^*})$ holds identically.
  - Arm C's BCN prediction $R(\Lambda_c)^{\mathrm{BCN}} = \mathbf{0.322711}$ matches merged `#18997`'s zero-fit diquark $R(\Lambda_c) = \mathbf{0.322807}$ to **`-0.0295%` (`295 ppm`)**!
  - Evaluated at HFLAV 2024 experimental $R(D) = 0.342(26)$ & $R(D^*) = 0.287(12)$, BCN predicts $R(\Lambda_c)^{\mathrm{BCN,exp}} = \mathbf{0.3676 \pm 0.0135}$ vs LHCb 2022 `0.242 ± 0.076` (`-1.63σ` tension), underscoring $R(\Lambda_c)$ as a decisive discriminator of the $b \to c\tau\nu$ anomaly.
- **Exclusive $|V_{ub}|/|V_{cb}|$ & Unitarity-Triangle Side $R_u$ Lock:**
  - Exact UT side identity $R_u = |V_{ud} V_{ub}|/(|V_{cd} V_{cb}|) = \sqrt{\bar\rho^2 + \bar\eta^2}$ certified to **`5.02 × 10⁻⁸⁵`** across all 6 QOU CKM arms.
  - QOU's $|V_{ub}|/|V_{cb}| = \mathbf{0.09189}$ (`stage2_wave14`, **`+0.22σ`** vs HFLAV `0.0910(40)`) and **`0.09452–0.09459`** (`stage3_ribbon/iwahori/down_and_cu`, **`+0.88σ–+0.90σ`** vs HFLAV, `+1.92σ–+1.93σ` vs LHCb 2015 `0.083(6)`).

---

## 2. Quantitative Tables (`selected = "none"`, `fitted_parameters = 0`)

### Table A: Semileptonic $B \to D^{(*)} \ell \bar\nu_\ell$ LFU Ratios & BCN Sum Rule

| Arm | $R(D)$ (`τ/eμ`) | Pull vs HFLAV SM | $R(D^*)$ (`τ/eμ`) | Pull vs HFLAV SM | $F_L(D^*)$ | $P_\tau(D^*)$ | BCN $R(\Lambda_c)$ | vs `#18997` |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `arm_a_iw_dipole_zero_fit` | `0.29155` | `-1.61σ` | `0.24672` | `-1.46σ` | `0.4474` | `-0.5219` | `0.31531` | `-2.32%` |
| `arm_b_qou_hqet_nlo_zero_fit` | **`0.30349`** | `+1.37σ` | **`0.24755`** | `-1.29σ` | **`0.4642`** | **`-0.4922`** | **`0.31949`** | `-1.03%` |
| `arm_c_cln1998_hflav_benchmark` | **`0.30197`** | **`+0.99σ`** | **`0.25143`** | **`-0.51σ`** | `0.4548` | `-0.5043` | **`0.32271`** | **`-0.030%`** |
| **HFLAV 2024 SM** | `0.298(4)` | — | `0.254(5)` | — | `0.46(4)` | `-0.497(13)` | `0.324(4)` | `#18997`: `0.32281` |
| **HFLAV 2024 Exp / LHCb** | `0.342(26)` | `+1.69σ` | `0.287(12)` | `+2.54σ` | `0.43(7)` | `-0.38(54)` | `0.3676(135)` (BCN) | LHCb: `0.242(76)` |

### Table B: Exclusive $|V_{ub}|/|V_{cb}|$ & LHCb $\Lambda_b$ Yield Ratio Across All 6 QOU CKM Arms

| CKM Arm | $|V_{ub}|/|V_{cb}|$ | Pull vs HFLAV `0.0910(40)` | Pull vs LHCb `0.083(6)` | Pred. $\Lambda_b$ Yield ($\times 10^{-2}$) | UT $R_u$ Lock Err |
| :--- | ---: | ---: | ---: | ---: | ---: |
| `stage2_wave14_jm_h5_unframed` | **`0.09189`** | **`+0.22σ`** | `+1.48σ` | `1.242` | `< 10⁻⁸⁴` |
| `stage3_wave15_ribbon_framed_ad` | **`0.09459`** | **`+0.90σ`** | `+1.93σ` | `1.316` | `< 10⁻⁸⁴` |
| `stage3_wave15_asym_iwahori_ad` | **`0.09452`** | **`+0.88σ`** | `+1.92σ` | `1.314` | `< 10⁻⁸⁴` |
| `stage3_wave15_ribbon_down_sector` | `0.09674` | `+1.44σ` | `+2.29σ` | `1.377` | `< 10⁻⁸⁴` |
| `stage3_wave15_ribbon_down_and_cu` | **`0.09459`** | **`+0.90σ`** | `+1.93σ` | `1.316` | `< 10⁻⁸⁴` |
| `stage3_wave15_p7_chiral_non_n40` | `0.09458` | `+0.89σ` | `+1.93σ` | `1.316` | `< 10⁻⁸⁴` |
| `pdg2024_ckm_benchmark` | `0.08922` | `-0.45σ` | `+1.04σ` | `1.171` | — |
| **LHCb 2015 / HFLAV 2024** | `0.083(6)` / `0.0910(40)` | — | — | `1.00(9)` | — |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.BToDDstarLFURatiosAndVubVcbBridge`)

All 13 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/BToDDstarLFURatiosAndVubVcbBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 sorry`, `0` custom axioms, `0/0/0` lint):

1. `zero_recoil_identity`, `recoil_excess_identity`, `recoil_window_lepton_mass_shrinkage`, `q2max_phase_space_window_ordering`: Exact recoil kinematics $m_\tau^2 < (M_B - M_{D^*})^2 < (M_B - M_D)^2$ and zero-recoil $w(q^2_{\max}) = 1$.
2. `vector_helicity_cubic_identity`, `vector_helicity_strict_suppression`, `vector_helicity_strictly_decreasing`, `total_helicity_cubic_suppression`: Exact cubic suppression $0 < (1 - \rho)^2(1 + \rho/2) < 1$ and $0 < (1 - \rho)^2(1 + 2\rho) < 1$, strictly decreasing on $\rho \in (0, 1)$.
3. `lfu_ratio_ckm_gf_cancellation`, `lfu_ratio_strict_ordering`: Exact $G_F^2 |V_{cb}|^2$ cancellation and strict phase-space hierarchy $0 < R(D^*) < R(D) < 1$.
4. `bcn_sum_rule_convex_bracket`, `bcn_sum_rule_shift_and_sm_fixed_point`: Exact BCN 2019 convex bracket $\min(r_D, r_{D^*}) \le r_{\Lambda_c} \le \max(r_D, r_{D^*})$ and SM fixed-point preservation.
5. `cln_conformal_variable_bounds`, `exclusive_vub_vcb_ut_side_and_lhcb_lock`, `wave18_concrete_witness`: CLN conformal variable $0 < z < 1$ for $w > 1$, exact UT side $R_u$ lock to LHCb baryon yield ratio, and concrete `ℤ` witness.

---

## 4. Literature References

1. I. Caprini, L. Lellouch & M. Neubert, *"Dispersive Bounds on the Shape of $\bar B \to D^{(*)}\ell\bar\nu$ Form Factors"*, Nucl. Phys. B **530**, 153–181 (1998), hep-ph/9712417.
2. S. Fajfer, J. F. Kamenik & I. Nišandžić, *"On the $B \to D^* \tau \bar\nu_\tau$ Sensitivity to New Physics"*, Phys. Rev. D **85**, 094025 (2012), arXiv:1203.2654.
3. M. Blanke, A. Crivellin, S. de Boer, T. Kitahara, M. Moscati, U. Nierste & I. Nišandžić, *"Impact of Polarization Observables and $B_c \to \tau\nu$ on New Physics Explanations of the $b \to c\tau\nu$ Anomaly"*, Phys. Rev. D **99**, 075006 (2019), arXiv:1811.09603.
4. F. U. Bernlochner, Z. Ligeti, D. J. Robinson & W. L. Sutcliffe, *"New Predictions for $\Lambda_b \to \Lambda_c$ Semileptonic Decays and Tests of Heavy Quark Symmetry"*, Phys. Rev. Lett. **121**, 202001 (2018); Phys. Rev. D **99**, 055008 (2019).
5. R. Aaij et al. (LHCb Collaboration), *"Observation of the Decay $\Lambda_b^0 \to \Lambda_c^+ \tau^- \bar\nu_\tau$"*, Phys. Rev. Lett. **128**, 191803 (2022), arXiv:2201.03497.
6. R. Aaij et al. (LHCb Collaboration), *"Determination of the Quark Coupling Strength $|V_{ub}|$ Using Baryonic Decays"*, Nature Phys. **11**, 743–747 (2015), arXiv:1504.01568.
7. W. Detmold, C. Lehner & S. Meinel, *"$\Lambda_b \to p \ell^- \bar\nu_\ell$ and $\Lambda_b \to \Lambda_c \ell^- \bar\nu_\ell$ Form Factors from Lattice QCD with Relativistic Heavy Quarks"*, Phys. Rev. D **92**, 034503 (2015), arXiv:1503.01421.
8. M. Neubert, *"Heavy-Quark Symmetry"*, Phys. Rept. **245**, 259–396 (1994), hep-ph/9306320.
9. Y. Amhis et al. (HFLAV Collaboration), *"Averages of $b$-Hadron, $c$-Hadron, and $\tau$-Lepton Properties as of 2021"*, Phys. Rev. D **107**, 052008 (2023) & 2024 updates.
10. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
