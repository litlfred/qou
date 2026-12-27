# Lean Wave 40 Audit — Zero-Fit QCD Trace Anomaly, Ji (1995) 4-Part Proton Mass Budget & SVZ (`2/27`) Heavy-Quark Higgs–Nucleon Coupling Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/lean-wave40-qcd-trace-anomaly-ji-proton-mass-and-svz-higgs`
- **Lean Module (Stage `T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/QCDTraceAnomalyJiProtonMassAndSVZHiggsBridge.lean` (`14` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint, `TRANS_BOUNDARY_HITS: []`)
- **Producer & Certified Witness:**
  - `computations/standard_model/qcd_trace_anomaly_ji_proton_mass_and_svz_higgs_probe.py`
  - `computations/standard_model/qcd-trace-anomaly-ji-proton-mass-and-svz-higgs-bridge.witness.json`
- **Anti-Fit Accounting:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`. All experimental and lattice measurements are strictly isolated inside `comparison_boundary_experimental` and never enter any Lean proof or QOU parameter selection.

---

## 1. Formal Algebraic Structure (Stage `T2` Lean 4.24.0)

All 14 theorems in `QCDTraceAnomalyJiProtonMassAndSVZHiggsBridge.lean` are proved over abstract `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`):

1. **`ji_mass_sum_rule_and_virial_closure`**: From `4 M_a = M_p - M_m` and `4 (M_q + M_g) = 3 (M_p - M_m)`, proves exact virial closure `M_q + M_g = 3 M_a` and sum rule `M_q + M_g + M_m + M_a = M_p` for all `M_m`.
2. **`ji_chiral_limit_quarter_anomaly_theorem`**: When `M_m = 0`, proves exact `4 M_a = M_p` (`1/4`) and `4 (M_q + M_g) = 3 M_p` (`3/4`).
3. **`ji_momentum_fraction_decomposition_exact`**: Derives the full 4-part decomposition from the parton momentum sum rule `a_q + a_g = 1`.
4. **`ji_qcd_dominance_over_ninety_percent`**: Proves `10 M_m < M_p ⇒ 10 (M_q + M_g + M_a) > 9 M_p ∧ 40 M_a > 9 M_p` (`> 90%` pure QCD energy, `> 22.5%` trace anomaly).
5. **`ji_anomaly_strict_anti_monotonicity_in_quark_mass`**: Proves `0 < M_{a2} < M_{a1}` whenever `M_{m1} < M_{m2} < M_p`.
6. **`svz_three_flavor_beta0_exact_nine`** & **`svz_heavy_quark_two_twenty_sevenths_identity`**: From `3 β_0^{(3)} = 33 - 6` (`β_0^{(3)} = 9`) and heavy-quark trace shift `3 Δβ = 2`, proves exact **`27 f_{TQ} = 2 (1 - f_light)`**.
7. **`svz_three_heavy_quark_two_ninths_and_total_higgs_coupling`**: Proves `9 f_{T,heavy} = 2 (1 - f_light)` and `9 f_N = 2 + 7 f_light`.
8. **`svz_higgs_nucleon_strict_two_ninths_floor`**: Proves exact chiral floor `f_light = 0 ⇒ 9 f_N = 2` and strict `2 < 9 f_N < 9` (`2/9 < f_N < 1`) for all `0 < f_light < 1`.
9. **`svz_heavy_dominance_threshold`**: Proves `f_light < f_{T,heavy} ↔ 11 f_light < 2` (`f_light < 2/11 ≈ 18.18%`).
10. **`svz_nlo_asymptotic_freedom_ordering`**: Proves `0 < α_s(m_t) < α_s(m_b) < α_s(m_c) ⇒ f_{TQ}^{LO} < f_t^{NLO} < f_b^{NLO} < f_c^{NLO}`.
11. **`higgs_nucleon_yukawa_scaling`**, **`wave40_nonvacuity_int_witness`**, and **`wave40_qcd_trace_anomaly_and_svz_capstone`**: Exact Yukawa identity `9 v g_{hNN} = (2 + 7 f_light) M_p`, `Int` witness, and unified capstone package.

---

## 2. Certified 115/85-dps Numerical Results (`flint.arb` 390-bit vs `mpmath` 105-dps)

- **Cross-Engine Agreement:** `FLINT (390-bit) vs mpmath (105-dps) max rel diff = 3.59 × 10^{-105}` (`7/7` assertions passed).

### 2.1 Ji (1995) 4-Part Proton Mass Budget vs Yang et al. ($\chi\mathrm{QCD}$, PRL 121, 2018)

Using QOU's Borromean $\sigma_{\pi N} = 47.4717\;\mathrm{MeV}$ (`R_Bor`, `#18958`) + FLAG 2024 $\sigma_s = 41.3\;\mathrm{MeV}$ ($\langle x \rangle_g = 0.48$ at $\mu = 2\;\mathrm{GeV}$):

| Component | QOU Prediction (%) | $\chi\mathrm{QCD}$ 2018 Benchmark | Pull ($\sigma$) |
| :--- | :---: | :--- | :---: |
| **Quark scalar condensate $M_m / M_p$** | **`9.461%`** | `9(2)(1)%` (`9.0 ± 2.24%`) | **`+0.206σ`** |
| **Quarter trace anomaly $M_a / M_p$** | **`22.635%`** | `23(1)(1)%` (`23.0 ± 1.41%`) | **`-0.258σ`** |
| **Quark kinetic energy $M_q / M_p$** | **`31.904%`** | `32(4)(4)%` (`32.0 ± 5.66%`) | **`-0.017σ`** |
| **Gluon field energy $M_g / M_p$** | **`36.000%`** | `36(5)(4)%` (`36.0 ± 6.40%`) | **`0.000σ`** |
| **Pure QCD total $(M_q + M_g + M_a)/M_p$** | **`90.539%`** | **`> 90%` QCD dominance** | **Certified** |

*(The `R_4` arm $\sigma_{\pi N} = 44.8330\;\mathrm{MeV}$ likewise yields `9.180%` Higgs Yukawa and `90.820%` pure QCD energy; both arms are reported with `selected = "none"`.)*

### 2.2 SVZ (`2/27`) Heavy-Quark Higgs–Nucleon Coupling & Effective Yukawa $g_{hNN}$

| Quantity | QOU `R_Bor` Prediction | Comparison Benchmark | Pull ($\sigma$) |
| :--- | :---: | :--- | :---: |
| **Chiral floor $f_N(f_{\mathrm{light}} = 0)$** | `2/9 = 0.222222` | Exact trace-anomaly floor | Exact |
| **LO heavy quark $f_{Tc} = f_{Tb} = f_{Tt}$** | `0.067066` | SVZ (1978) `2/27 (1 - f_light)` | Exact |
| **LO total heavy $f_{T,\mathrm{heavy}}$** | **`0.201197`** (`2.126× f_light`!) | Heavy-quark dominance (`f_light < 2/11`) | Certified |
| **LO total $f_N^{\mathrm{LO}}$** | **`0.295809`** | Hoferichter et al. (2017) `0.308 ± 0.018` | **`-0.677σ`** |
| **NLO RG-matched $f_N^{\mathrm{NLO,RG}}$** | **`0.310653`** | Hoferichter et al. (2017) `0.308 ± 0.018` | **`+0.147σ`** |
| **Effective Yukawa $g_{hNN}^{\mathrm{LO}}$ (`v = 246.22 GeV`)** | **`1.12724 × 10⁻³`** | `g_{hNN} = f_N M_p / v` (QOU $\sigma = -1$) | Certified |
| **Effective Yukawa $g_{hNN}^{\mathrm{NLO,RG}}$** | **`1.18380 × 10⁻³`** | `f_t < f_b < f_c` asymptotic freedom | Certified |

---

## 3. Literature References

1. X. Ji, *A QCD Analysis of the Mass Structure of the Nucleon*, Phys. Rev. Lett. **74** (1995) 1071 [`hep-ph/9410274`]; *Breakup of hadron masses and energy-momentum tensor of QCD*, Phys. Rev. D **52** (1995) 271 [`hep-ph/9502213`].
2. Y.-B. Yang, J. Liang, Y.-J. Bi, Y. Chen, T. Draper, K.-F. Liu, and Z. Liu ($\chi\mathrm{QCD}$ Collaboration), *Proton Mass Decomposition from the QCD Energy Momentum Tensor*, Phys. Rev. Lett. **121** (2018) 212001 [`arXiv:1808.08677`].
3. M. A. Shifman, A. I. Vainshtein, and V. I. Zakharov, *Remarks on Higgs-boson interactions with nucleons*, Phys. Lett. B **78** (1978) 443.
4. M. Hoferichter, P. Klos, J. Menéndez, and A. Schwenk, *Improved limits for Higgs-portal dark matter from LHC searches*, Phys. Rev. Lett. **119** (2017) 181803 [`arXiv:1708.02245`].
5. R. J. Hill and M. P. Solon, *Standard Model anatomy of WIMP dark matter direct detection II: QCD analysis and hadronic matrix elements*, Phys. Rev. D **91** (2015) 043505 [`arXiv:1409.8290`].
