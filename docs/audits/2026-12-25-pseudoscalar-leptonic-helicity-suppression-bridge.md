# Audit: Gap #9 Wave-21 — Purely Leptonic Pseudoscalar Meson Decays $P^- \to \ell^- \bar\nu_\ell$ Across All 6 Flavors ($\pi^-, K^-, D^-, D_s^-, B^-, B_c^-$): Exact Chiral Helicity Suppression, Marciano–Sirlin QED Locks & Global 6-Flavor Closure Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/gap9-wave21-pseudoscalar-leptonic-helicity-suppression-6-flavors`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/PseudoscalarLeptonicHelicitySuppressionBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, 10 theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/pseudoscalar_leptonic_helicity_suppression_probe.py` (115-dps `flint.arb`/`flint.acb.polylog` + `mpmath` cross-check, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/pseudoscalar-leptonic-helicity-suppression-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 6 Merged QOU Witnesses

Wave-21 unites six merged zero-fit QOU witnesses (proton anchor, `fitted_parameters = 0`, `selected = "none"`):

1. **Master Atlas (`master-atlas-80dps.witness.json`):** Proton anchor $q_0$, $m_e$, $m_\mu / m_e$, $M_{\pi^\pm}$.
2. **`#18926` (`muon-lepton-radiative-bridge.witness.json`):** QOU Koide $m_\tau / m_e \implies m_\tau = 1776.96937\;\mathrm{MeV}$.
3. **`#18969` (`weak-running-and-tau-lifetime-bridge.witness.json`):** Promoted `σ = -1` $G_F = 1.16637877 \times 10^{-5}\;\mathrm{GeV}^{-2}$, Form C $1/\alpha_{\mathrm{EM}}(0) = 137.035999174$.
4. **`#18968` (`vector-meson-leptonic-radiative-and-ksrf-bridge.witness.json`):** QOU $f_\pi = 92.9656\;\mathrm{MeV} \implies F_\pi^{\mathrm{QOU}} = \sqrt{2}\,f_\pi = 131.473\;\mathrm{MeV}$ (`+0.98%` vs FLAG 2024 `130.2(8) MeV`).
5. **Wave-9 (`heavy-meson-leptonic-hqet-bridge.witness.json`):** Cross-check of $R_{\tau/\mu}(D, D_s, B)$ (agrees to relative diff `< 1e-10`).
6. **Wave-18 Bring-Curve CKM (`bring-curve-cp-and-heavy-quark-bridge.witness.json`):** All 6 QOU CKM arms (`V_ud, V_us, V_ub, V_cb`, exact column unitarity for `V_cd, V_cs`).

### Headline Results

- **Exact Chiral Helicity Maximum at $m_\ell^2 = M_P^2 / 3$:**
  - Proved over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` via the exact SOS identity $4 - 27 x (1 - x)^2 = (1 - 3 x)^2 (4 - 3 x) \ge 0$ (`x = m_\ell^2 / M_P^2 \in [0, 1]`), with equality iff $x = 1/3$ ($m_\ell = M_P / \sqrt{3}$).
  - Certified $0 < x(1 - x)^2 < 4/27$ across all 16 kinematically open $(P, \ell)$ channels (`max_flint_arb_rad = 1.124 × 10⁻¹¹²`, `mpmath` cross-check `5.00 × 10⁻⁸⁹`).
- **Exact Flavor-Monotonic $f_P |V_{Qq}|$-Free LFU Ladders:**
  - **`R_{e/μ}(P)` strictly decreasing above the chiral floor $m_e^2/m_\mu^2 = 2.339 \times 10^{-5}$:**
    $$R_{e/\mu}(\pi) > R_{e/\mu}(K) > R_{e/\mu}(D) > R_{e/\mu}(D_s) > R_{e/\mu}(B) > R_{e/\mu}(B_c) > \frac{m_e^2}{m_\mu^2}$$
  - **`R_{τ/μ}(P)` strictly increasing below the chiral ceiling $(m_\tau/m_\mu)^2 = 282.85$:**
    Proved exact algebraic threshold $R_{\tau/\mu}(P) > 1 \iff M_P^2 > m_\tau^2 + m_\tau m_\mu + m_\mu^2$ ($M_{\mathrm{thr}} = \mathbf{1832.09\;\mathrm{MeV}} < M_D = 1869.66\;\mathrm{MeV}$), locking:
    $$1 < R_{\tau/\mu}(D) = 2.662 < R_{\tau/\mu}(D_s) = \mathbf{9.737} < R_{\tau/\mu}(B) = \mathbf{222.57} < R_{\tau/\mu}(B_c) = \mathbf{239.43} < 282.85$$
    with zero-fit $R_{\tau/\mu}(D_s) = \mathbf{9.73695}$ (**`+0.167σ`** vs BESIII/PDG `9.67 ± 0.40`!).
- **First-Principles Kinoshita / Marciano–Sirlin QED Locks on $\pi_{e2}/\pi_{\mu 2}$ & $K_{e2}/K_{\mu 2}$ (`flint.acb.polylog(2)` at Form C $\alpha_{\mathrm{EM}}(0)$):**
  - **$\pi_{e2}/\pi_{\mu 2}$:** Tree `1.28335 × 10⁻⁴` (`+22.02σ` excluded!) $\to$ zero-fit pointlike 1L + 2L-LL **`1.23361 × 10⁻⁴`** (**`+0.396σ`** vs PIENU/PDG `1.2327(23) × 10⁻⁴`, **`55.65×` error collapse!**); Cirigliano–Rosell ChPT SD arm **`1.23515 × 10⁻⁴`** (`+1.06σ` vs PDG, exact match to SM `1.2352(1) × 10⁻⁴`!).
  - **$K_{e2}/K_{\mu 2}$:** Tree `2.56896 × 10⁻⁵` (`+9.00σ` excluded!) $\to$ zero-fit pointlike 1L + 2L-LL **`2.47308 × 10⁻⁵`** (`-1.66σ` vs NA62 `2.488(9) × 10⁻⁵`, **`5.43×` collapse!**); CR07 arm **`2.47693 × 10⁻⁵`** (`-1.23σ` vs NA62, exact match to SM `2.477(1) × 10⁻⁵`!).
- **Global 6-Flavor Absolute Branching Ratios Across All 6 QOU CKM Arms (`selected = "none"`):**
  - **ALL 6 QOU CKM arms** predict $\mathcal{B}(B^- \to \tau^-\bar\nu_\tau) \in [\mathbf{0.865}, \mathbf{1.016}] \times 10^{-4}$ (**`-0.31σ` to `-0.94σ`** vs Belle/BaBar/PDG `1.09 ± 0.24 × 10⁻⁴`!).
  - Zero-fit $\mathcal{B}(B_c^- \to \tau^-\bar\nu_\tau) = \mathbf{2.06\%\text{–}2.28\%}$ (cleanly inside the SM `2.3 ± 0.3%` window).

---

## 2. Quantitative Tables (`selected = "none"`, `fitted_parameters = 0`)

### Table A: 6-Flavor LFU Ratio Ladders & Marciano–Sirlin QED Radiative Locks

| Meson $P^-$ | $M_P$ [MeV] | $R_{e/\mu}^{(0)}$ (tree) | $\delta_{\mathrm{QED}}^{(1)}$ (MS93) | $R_{e/\mu}^{\mathrm{pt+2LL}}$ / CR07 | Exp. $R_{e/\mu}$ | $R_{\tau/\mu}^{(0)}$ | Exp. $R_{\tau/\mu}$ |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| $\pi^-$ | `139.570` | `1.28335e-4` (`+22.0σ`) | `-3.929%` | **`1.23361e-4` (`+0.40σ`)** / `1.23515e-4` | `1.2327(23)e-4` | — | — |
| $K^-$ | `493.677` | `2.56896e-5` (`+9.00σ`) | `-3.786%` | **`2.47308e-5` (`-1.66σ`)** / `2.47693e-5` | `2.488(9)e-5` | — | — |
| $D^-$ | `1869.66` | `2.35398e-5` | `-3.733%` | `2.26736e-5` | — | `2.66155` | `3.21(74)` |
| $D_s^-$ | `1968.35` | `2.35252e-5` | `-3.731%` | `2.26600e-5` | — | **`9.73695` (`+0.17σ`)** | `9.67(40)` |
| $B^-$ | `5279.41` | `2.34088e-5` | `-3.719%` | `2.25506e-5` | — | **`222.569`** | — |
| $B_c^-$ | `6274.47` | `2.34033e-5` | `-3.718%` | `2.25456e-5` | — | **`239.431`** | — |
| *Asymptotic* | $\infty$ | `2.33901e-5` | `-3.715%` | — | — | `282.847` | — |

### Table B: Global $\mathcal{B}(B^- \to \tau^-\bar\nu)$ & $\mathcal{B}(B_c^- \to \tau^-\bar\nu)$ Across All 6 QOU CKM Arms

| QOU CKM Arm | $\mathcal{B}(B^- \to \tau^-\bar\nu)$ ($10^{-4}$) | Pull vs PDG `1.09(24)e-4` | $\mathcal{B}(B_c^- \to \tau^-\bar\nu)$ (%) |
| :--- | ---: | ---: | ---: |
| `stage2_wave14_jm_h5_unframed` | `0.8649` | `-0.94σ` | `2.060%` |
| `stage3_wave15_ribbon_framed_ad` | `0.9155` | `-0.73σ` | `2.058%` |
| `stage3_wave15_asym_iwahori_ad` | `0.9141` | `-0.73σ` | `2.058%` |
| `stage3_wave15_ribbon_down_sector` | `0.9871` | `-0.43σ` | `2.121%` |
| `stage3_wave15_ribbon_down_and_cu` | **`1.0161`** | **`-0.31σ`** | **`2.284%`** |
| `stage3_wave15_p7_chiral_non_n40` | `0.9154` | `-0.73σ` | `2.058%` |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.PseudoscalarLeptonicHelicitySuppressionBridge`)

All 10 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/PseudoscalarLeptonicHelicitySuppressionBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 sorry`, `0` custom axioms, `0/0/0` lint):

1. `chiral_helicity_master_zeros`, `chiral_helicity_master_positive`: Exact vanishing at `m_l = 0` and `m_l = M_P`, positivity on `(0, M_P)`.
2. `chiral_helicity_maximum_sos_identity`, `chiral_helicity_unique_maximum_at_one_third`, `chiral_helicity_homogeneous_ceiling`: Exact SOS `4 - 27 x(1-x)^2 = (1 - 3x)^2 (4 - 3x) ≥ 0` proving unique maximum at `m_l^2 = M_P^2 / 3`.
3. `lfu_ratio_fp_vqq_gf_cancellation`, `lfu_e_over_mu_strictly_decreasing_in_meson_mass`, `lfu_tau_over_mu_strictly_increasing_in_meson_mass`, `tau_over_mu_helicity_enhancement_threshold_iff`, `wave21_concrete_witness`: Exact $f_P |V_{Qq}| G_F$ cancellation, strict 6-flavor monotonicity ladders, exact `M_P^2 > m_tau^2 + m_tau m_mu + m_mu^2` enhancement threshold iff, and concrete `ℤ` witness.

---

## 4. Literature References

1. T. Kinoshita, *"Radiative Corrections to $\pi\text{–}e$ Decay"*, Phys. Rev. Lett. **2**, 477–478 (1959).
2. W. J. Marciano & A. Sirlin, *"Radiative Corrections to $\pi_{\ell 2}$ Decays"*, Phys. Rev. Lett. **71**, 3629–3632 (1993).
3. V. Cirigliano & I. Rosell, *"Two-Loop Effective Theory Analysis of $\pi(K) \to e\bar\nu_e [\gamma]$ Branching Ratios"*, Phys. Rev. Lett. **99**, 231801 (2007), arXiv:0707.3439.
4. A. Aguilar-Arevalo et al. (PIENU Collaboration), *"Improved Measurement of the $\pi \to e\nu$ Branching Ratio"*, Phys. Rev. Lett. **115**, 071801 (2015), arXiv:1506.05845.
5. C. Lazzeroni et al. (NA62 Collaboration), *"Precision Measurement of the Ratio of the Charged Kaon Leptonic Decay Rates"*, Phys. Lett. B **719**, 326–336 (2013), arXiv:1212.4012.
6. M. Ablikim et al. (BESIII Collaboration), *"Measurement of the Absolute Branching Fraction of $D_s^+ \to \tau^+ \nu_\tau$"*, Phys. Rev. Lett. **127**, 171801 (2021).
7. B. Kronenbitter et al. (Belle Collaboration), *"Measurement of the Branching Fraction of $B^+ \to \tau^+ \nu_\tau$ Decays"*, Phys. Rev. D **92**, 051102 (2015).
8. Y. Aoki et al. (FLAG Collaboration), *"FLAG Review 2024"*, arXiv:2411.04268.
9. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
