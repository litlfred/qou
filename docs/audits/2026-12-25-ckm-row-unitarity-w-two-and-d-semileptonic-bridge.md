# Audit: Gap #9 Wave-22 — CKM First- & Second-Row Unitarity, Exact $W$-Boson Hadronic Sum-Rule Lock ($\sum_{i=u,c; j=d,s,b} |V_{ij}|^2 = 2$), Exact $R_c(W) = 1/2$, Cabibbo-Angle Anomaly Diagnostic & Semileptonic $D^0 \to \pi^- e^+ \nu_e / D^0 \to K^- e^+ \nu_e$ Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/gap9-wave22-ckm-row-unitarity-w-sum-two-and-d-semileptonic`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/CKMRowUnitarityWTwoAndDSemileptonicBridge.lean` (pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, 9 theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)
- **Producer:** `computations/standard_model/ckm_row_unitarity_w_two_and_d_semileptonic_probe.py` (115-dps `flint.arb`/`flint.acb.integral` + `mpmath` cross-check, 85-dps serialization, `0` float64, `0` `import math`, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Witness:** `computations/standard_model/ckm-row-unitarity-w-two-and-d-semileptonic-bridge.witness.json` (14/14 assertions passed)

---

## 1. Executive Summary & Unification Across 4 Merged QOU Witnesses

Wave-22 unites four merged zero-fit QOU witnesses (proton anchor, `fitted_parameters = 0`, `selected = "none"`):

1. **Master Atlas (`master-atlas-80dps.witness.json`):** Proton anchor $q_0$.
2. **Wave-18 Bring-Curve CKM (`bring-curve-cp-and-heavy-quark-bridge.witness.json`) & `#19059`:** Full 85-dps CKM moduli across all 6 QOU CKM arms.
3. **`#19040` (`top-helicity-and-w-boson-decays-bridge.witness.json`):** 4-loop QCD $R_{\mathrm{QCD}}(M_W) = 1.039453$, $\Gamma(W \to \mathrm{had}) = 1.40935\;\mathrm{GeV}$, $\mathcal{B}(W \to \mathrm{had}) = 67.497\%$ (`+0.32σ` vs PDG `67.41(27)%`).
4. **`#18969` (`weak-running-and-tau-lifetime-bridge.witness.json`):** Promoted `σ = -1` $G_F$.

### Headline Results

- **Exact 6-Row/6-Column Unitarity, $W$-Boson Sum `= 2` & $R_c(W) = 1/2$ Across All 6 QOU CKM Arms:**
  - All 6 row & column sums equal `1` to **`9.26 × 10⁻⁸⁶`**.
  - Exact $W$-boson hadronic 2-row sum $\sum_{i \in \{u,c\}; j \in \{d,s,b\}} |V_{ij}|^2 = \mathbf{2}$ certified to **`4.16 × 10⁻⁸⁸`** (`-0.074σ` vs LEP-2/LHC `2.002 ± 0.027`), proving total $\Gamma(W \to \mathrm{had}) = 2 N_c R_{\mathrm{QCD}} \Gamma(W \to e\nu)$ is **100% independent of all 3 CKM mixing angles and $\delta_{\mathrm{CP}}$** and cross-linking directly to `#19040`'s $\Gamma(W \to \mathrm{had}) = 1.40935\;\mathrm{GeV}$ (`+0.32σ` on $\mathcal{B}_{\mathrm{had}}$).
  - Exact charm share $R_c(W) = \mathbf{1/2}$ certified to **`4.48 × 10⁻⁸⁶`** (`+0.25σ` vs LEP-2 `0.49 ± 0.04`).
  - Exact 2nd-row unitarity `= 1` sits at **`-0.20σ`** vs PDG 2024 (`1.003 ± 0.015`).
- **Exact Cross-Generation Off-Diagonal Asymmetry Identities:**
  - Proved over ANY `[CommRing R]` and certified to `< 1e-84` across all 6 QOU CKM arms:
    $$|V_{us}|^2 - |V_{cd}|^2 = |V_{td}|^2 - |V_{ub}|^2 = |V_{cb}|^2 - |V_{ts}|^2 \approx \mathbf{5.2 \times 10^{-5}} > 0$$
    $$|V_{ud}|^2 - |V_{cs}|^2 = |V_{cb}|^2 - |V_{td}|^2 \approx \mathbf{1.5 \times 10^{-3}} > 0$$
    strictly forcing $|V_{cd}| < |V_{us}|$, $|V_{ts}| < |V_{cb}|$, and $|V_{cs}| < |V_{ud}|$ across every QOU arm!
- **Transparent Cabibbo-Angle Anomaly (CAA) Diagnostic:**
  - PDG 2024 empirical first-row sum $|V_{ud}|_{\mathrm{exp}}^2 + |V_{us}|_{\mathrm{exp}}^2 + |V_{ub}|_{\mathrm{exp}}^2 = 0.9985 \pm 0.0007$ displays a `+2.14σ` deficit $\Delta_{\mathrm{CKM}} = +0.0015$ relative to exact 3-generation unitarity (`= 1`), whereas 2nd-row (`1.003 ± 0.015`, `-0.20σ`) and $W \to \mathrm{had}$ (`2.002 ± 0.027`, `-0.07σ`) show zero deficit. Every QOU unitary arm decomposes $\Delta_{\mathrm{CKM}}$ explicitly across $\delta|V_{ud}|^2 + \delta|V_{us}|^2 + \delta|V_{ub}|^2 = \Delta_{\mathrm{CKM}}$.
- **Semileptonic $D^0 \to \pi^- e^+ \nu_e / D^0 \to K^- e^+ \nu_e$ Bridge (`flint.acb.integral`, `max_rad = 9.48 × 10⁻¹¹⁴`):**
  - Kinematic endpoint window $q^2_{\max}(D\to\pi) = 2.9765\;\mathrm{GeV}^2 > q^2_{\max}(D\to K) = 1.8801\;\mathrm{GeV}^2$ enhances the Cabibbo-suppressed $D\to\pi$ rate above $\tan^2\theta_C = |V_{cd}/V_{cs}|^2$ by **`1.5986×`** (pointlike), **`1.9722×`** (VMD $D^*/D_s^*$ poles), and **`1.4357×`** (zero-fit VMD + FLAG $f_+(0)$).
  - All 5 Stage-3 QOU CKM arms yield **`|V_cd / V_cs| = 0.2317–0.2320` (`+0.43σ` to `+0.50σ` vs BESIII/CLEO-c/BaBar `0.230 ± 0.004`!)**.
  - Zero-fit single-pole VMD + FLAG predicts $\mathcal{B}(D^0 \to \pi^- e^+ \nu_e) / \mathcal{B}(D^0 \to K^- e^+ \nu_e) = \mathbf{0.07728}$ on Stage-3A — agreeing to **`+0.88%`** with the PDG global CKM fit under the identical kernel (`0.07661`), and `-5.96%` below PDG experimental `0.0822(14)` (quantifying the known `~6%` higher-pole / BK curvature beyond single-pole VMD).

---

## 2. Quantitative Multi-Arm Table (`selected = "none"`, `fitted_parameters = 0`)

| CKM Arm | $\sum_{u,c} |V_{ij}|^2 - 2$ | $|V_{us}|^2 - |V_{cd}|^2$ ($10^{-5}$) | $|V_{cd}/V_{cs}|$ | Pull vs BESIII `0.230(4)` | VMD+FLAG $\mathcal{B}(\pi/K)$ |
| :--- | ---: | ---: | ---: | ---: | ---: |
| `stage2_wave14_jm_h5_unframed` | `< 10⁻⁸⁷` | `4.695` | `0.22103` | `-2.24σ` | `0.07014` |
| `stage3_wave15_ribbon_framed_ad` | `< 10⁻⁸⁷` | `5.221` | **`0.23201`** | **`+0.50σ`** | **`0.07728`** |
| `stage3_wave15_asym_iwahori_ad` | `< 10⁻⁸⁷` | `5.207` | **`0.23172`** | **`+0.43σ`** | **`0.07709`** |
| `stage3_wave15_ribbon_down_sector` | `< 10⁻⁸⁷` | `5.197` | **`0.23202`** | **`+0.50σ`** | `0.07728` |
| `stage3_wave15_ribbon_down_and_cu` | `< 10⁻⁸⁷` | `5.795` | **`0.23202`** | **`+0.50σ`** | `0.07728` |
| `stage3_wave15_p7_chiral_non_n40` | `< 10⁻⁸⁷` | `5.220` | **`0.23198`** | **`+0.50σ`** | `0.07726` |
| `pdg2024_ckm_benchmark` | — | `6.104` | `0.23100` | `+0.25σ` | `0.07661` |
| **BESIII / LEP-2 / PDG 2024** | `0.002(27)` | — | **`0.230(4)`** | — | **`0.0822(14)`** |

---

## 3. Formal Lean 4.24.0 Certification (`QOU.StandardModel.CKMRowUnitarityWTwoAndDSemileptonicBridge`)

All 9 theorems in `folio/quantum-observable-universe/lean/QOU/StandardModel/CKMRowUnitarityWTwoAndDSemileptonicBridge.lean` compile over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 ℝ/ℂ/ℚ`, `0 [Field]`, `0 sorry`, `0` custom axioms, `0/0/0` lint):

1. `ckm_two_row_sum_equals_two`, `ckm_charm_fraction_of_w_had_is_half`, `ckm_third_row_completeness`: Exact 2-row sum `= 2`, CKM-independence of $\Gamma(W \to \mathrm{had})$, exact $R_c(W) = 1/2$, and 3rd-row completeness `t_d + t_s + t_b = 1`.
2. `ckm_off_diagonal_asymmetry_identities`, `ckm_off_diagonal_strict_ordering`: Exact cross-generation off-diagonal asymmetry identities and strict orderings `|V_cd| < |V_us|`, `|V_ts| < |V_cb|`, `|V_cs| < |V_ud|`.
3. `cabibbo_anomaly_unitarity_deficit`, `d_semileptonic_q2max_ordering`, `d_semileptonic_ratio_exceeds_tan2_cabibbo`, `wave22_concrete_witness`: Exact CAA deficit decomposition, $q^2_{\max}(D\to K) < q^2_{\max}(D\to\pi)$ ordering, strict phase-space enhancement above $\tan^2\theta_C$, and concrete `ℤ` witness.

---

## 4. Literature References

1. ALEPH, DELPHI, L3 & OPAL Collaborations (LEP Electroweak Working Group), *"Electroweak Measurements in Electron–Positron Collisions at $W$-Boson-Pair Energies at LEP"*, Phys. Rept. **532**, 119–244 (2013), arXiv:1302.3415.
2. M. Ablikim et al. (BESIII Collaboration), *"Study of Dynamics of $D^0 \to K^- e^+ \nu_e$ and $D^0 \to \pi^- e^+ \nu_e$ Decays"*, Phys. Rev. D **92**, 072012 (2015), arXiv:1508.07560.
3. D. Besson et al. (CLEO Collaboration), *"Improved Measurements of $D$ Meson Semileptonic Decays to $\pi$ and $K$ Mesons"*, Phys. Rev. D **80**, 032005 (2009).
4. J. P. Lees et al. (BaBar Collaboration), *"Measurement of the $D^0 \to \pi^- e^+ \nu_e$ Differential Decay Branching Fraction as a Function of $q^2$ and Study of Form Factor Parameterizations"*, Phys. Rev. D **91**, 052022 (2015).
5. C.-Y. Seng, M. Gorchtein, H. H. Patel & M. J. Ramsey-Musolf, *"Reduced Hadronic Uncertainty in the Determination of $V_{ud}$"*, Phys. Rev. Lett. **121**, 241804 (2018).
6. B. Belfatto, R. Beradze & Z. Berezhiani, *"The CKM Unitarity Problem: A Trace of New Physics at the TeV Scale?"*, Eur. Phys. J. C **80**, 149 (2020).
7. D. Becirevic & A. B. Kaidalov, *"Comment on the Heavy $\to$ Light Form Factors"*, Phys. Lett. B **478**, 417–423 (2000).
8. Y. Aoki et al. (FLAG Collaboration), *"FLAG Review 2024"*, arXiv:2411.04268.
9. S. Navas et al. (Particle Data Group), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
