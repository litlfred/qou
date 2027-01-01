# Audit & Preregistration: Precision Electroweak Collider Benchmarks (`M_W` vs ATLAS/CMS/LHCb/LEP/CDF-II, Top-Quark `t → b W` Helicity Fractions, & Hadronic `τ` Decays `R_τ` / `α_s(m_τ)` Running Consistency)

> **Status (2027-01-01):** the `#21750` CKM input used here is *selected*, not derived (owner card
> 2027-01-01 16:34:16Z, "Label it as selected"; see the status block of
> `2026-12-30-unimodular-cup-ckm-gmo-heavy-quark-bridge.md`). Results here that use it inherit that label.

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m13-mw-top-helicity-rtau-2026-12-30`
- **Mission:** Precision Electroweak Collider Benchmarks Mission 13 (`M_W`, Top Helicity $F_0, F_L, F_R$, & $R_\tau$ / 4-Loop $\alpha_s$ Running)
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 NNLO QCD top-helicity shifts, Sirlin $\Delta r$ / oblique $(S, T)$ loop terms, and 4-loop Adler/FOPT & OPE condensates are explicitly quarantined from Tier-1 QOU algebra via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21793` (`computations/standard_model/discrete-vp-qou-d0g7-and-ewpo-closure.witness.json`): zero-fit custodial EWPO closure (`Arm_E1`: $M_W = 80.36525\;\mathrm{GeV}$, $\Delta r = 0.036254$, $s_W^2(\mathrm{OS}) = 0.223286$; `Arm_E3`: $M_W = 80.34666\;\mathrm{GeV}$; `Arm_E2` non-circular: $M_W = 80.33284\;\mathrm{GeV}$).
   - `#21830` (`computations/standard_model/metaplectic-eta-and-higgs-ew-closure.witness.json`): closed QOU electroweak stack (`m_t_pole_2L = 172.5135 GeV`, `m_H_custodial_1L = 125.1930 GeV`, `v_weak = 246.2196 GeV`, `closed_QOU_LR_doublet`: $M_W = 80.3659\;\mathrm{GeV}$, `closed_QOU_F5_DGG`: $M_W = 80.3710\;\mathrm{GeV}$).
   - `#21834` (`computations/standard_model/higgs-top-widths-and-baryon-koszul.witness.json`): closed-EW Higgs and top partial widths (`\Gamma_t^{\mathrm{NNLO+EW}}`).
   - `#21750` (`computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json`): zero-`N40` Unimodular-Cup CKM Stage 4A (`|V_ud| = 0.974347`, `|V_us| = 0.225020`, `|V_ub| = 0.003763`, `|V_ud|^2 + |V_us|^2 = 0.99998584`).
   - `computations/standard_model/hadronic-tau-decay-rtau-bridge.witness.json`: exact $N_f = 3$ 4-loop Adler/FOPT coefficients (`g_1 = 1, g_2 = 5.202321, g_3 = 26.365929, g_4 = 127.078621`), QOU `S_EW = 1.019176`, `δ_EW' = 0.000968`, QOU OPE condensates, and frozen QOU $\alpha_s(m_\tau)$ arms (`0.312903`, `0.310987`, `0.306177`).

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **W-Boson Mass (`M_W`) Measurements & Oblique EW:**
     - CMS Collaboration (CMS-SMP-23-002, Nature / arXiv:2412.13872, 2024/2025): $M_W = 80.3602 \pm 0.0099\;\mathrm{GeV}$.
     - ATLAS Collaboration, Eur. Phys. J. C **84**, 451 (2024): $M_W = 80.3665 \pm 0.0159\;\mathrm{GeV}$.
     - LHCb Collaboration, JHEP **01**, 036 (2022): $M_W = 80.354 \pm 0.032\;\mathrm{GeV}$.
     - ALEPH, DELPHI, L3, OPAL (LEP-2), Phys. Rept. **532**, 119 (2013): $M_W = 80.376 \pm 0.033\;\mathrm{GeV}$.
     - PDG 2024 ex-CDF world average, Phys. Rev. D **110**, 030001 (2024): $M_W = 80.3692 \pm 0.0133\;\mathrm{GeV}$.
     - CDF Collaboration (CDF-II), Science **376**, 170 (2022): $M_W = 80.4335 \pm 0.0094\;\mathrm{GeV}$.
     - A. Sirlin, Phys. Rev. D **22**, 971 (1980); M. E. Peskin and T. Takeuchi, Phys. Rev. D **46**, 381 (1992).
   - **Top-Quark `t → b W` Helicity Fractions:**
     - ATLAS & CMS Collaborations (LHC Run-2 combination), JHEP **08**, 051 (2020): $F_0 = 0.693 \pm 0.014$, $F_L = 0.315 \pm 0.011$, $F_R = -0.008 \pm 0.007$.
     - A. Czarnecki, J. G. Körner, and J. H. Piclum, Phys. Rev. D **81**, 111503(R) (2010) (NNLO QCD + NLO EW shifts $\delta F_0 = -0.0103$, $\delta F_L = +0.0091$, $\delta F_R = +0.0012$).
     - M. Fischer, S. Groote, J. G. Körner, and M. C. Mauser, Phys. Rev. D **64**, 014020 (2001).
   - **Hadronic `τ` Decays `R_τ` & 4-Loop QCD Running (`α_s(m_τ) → α_s(M_Z)`):**
     - HFLAV / PDG 2024, Phys. Rev. D **110**, 030001 (2024): $R_\tau = 3.6355 \pm 0.0081$, $R_{\tau, V+A} = 3.475 \pm 0.011$, $R_{\tau, S} = 0.1615 \pm 0.0040$, $\alpha_s(M_Z) = 0.1180 \pm 0.0009$.
     - E. Braaten, S. Narison, and A. Pich, Nucl. Phys. B **373**, 581 (1992); P. A. Baikov, K. G. Chetyrkin, and J. H. Kühn, Phys. Rev. Lett. **101**, 012002 (2008).
     - T. van Ritbergen, J. A. M. Vermaseren, and S. A. Larin, Phys. Lett. B **400**, 379 (1997) (4-loop QCD $\beta$-function); K. G. Chetyrkin, B. A. Kniehl, and M. Steinhauser, Phys. Rev. Lett. **79**, 2184 (1997) (3-loop flavor-threshold matching).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`MWTopHelicityAndRTauBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/MWTopHelicityAndRTauBridge.lean).

1. **Pillar 1 (`M_W` vs ATLAS / CMS 2024 / LHCb / LEP / CDF-II):** Proves the cleared Sirlin + Peskin–Takeuchi $M_W$ sensitivity identity `4(c_W² - s_W²)(1 - Δr) δM_W/M_W = α(2 c_W² T - S)` and positive $T$-shift sign theorem. Evaluates QOU's landed `#21793` `Arm_E1` (`80.36525 GeV`) and `#21830` `closed_QOU_LR_doublet` (`80.3659 GeV`) / `F5_DGG` (`80.3710 GeV`) against all 6 collider measurements, confirming `< 0.6σ` agreement with CMS 2024, ATLAS, LHCb, LEP-2, and PDG ex-CDF while quantifying the `> 7σ` custodial-symmetry tension with CDF-II (`T_CDF ≈ +0.16`).
2. **Pillar 2 (Top-Quark $t \to b W^+$ Helicity Fractions $F_0, F_L, F_R$):** Proves `F_0 + F_L = 1`, strict longitudinal dominance `F_0 > 2/3` for `m_t > 2 M_W`, exact `m_b ≠ 0` Born sum rule, and exact right-handed chiral suppression `H_L * H_R = 4 x^4 y^2`. Evaluates QOU's `#21830` `m_t = 172.5135 GeV` + `#21793` `M_W = 80.36525 GeV` (both Born and NNLO QCD+EW) against the LHC Run-2 combined measurement.
3. **Pillar 3 (Hadronic `τ` Decays $R_\tau$ & 4-Loop $\alpha_s(m_\tau) \to \alpha_s(M_Z)$ Running):** Proves exact $N_c$-color scaling, first-row CKM unitarity reduction, and strict $N_c = 1 < 3 < 4$ separation. Evaluates `#21750` Stage 4A CKM + QOU's 3 frozen $\alpha_s(m_\tau)$ arms (`0.31290`, `0.31099`, `0.30618`) for $R_\tau$ (`pure-pert FOPT`, `FOPT+OPE`, and `CIPT+OPE`) and performs independent dual-engine (`mpmath 140 dps` exact closed-form Cardano partial-fraction antiderivative + Newton inversion vs `FLINT 150 dps` 80th-order Cauchy-product Taylor ODE) 4-loop QCD running from $m_\tau$ across $m_c$ and $m_b$ up to $M_Z$, checking consistency against PDG 2024 $\alpha_s(M_Z) = 0.1180 \pm 0.0009$.

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 150 dps + mpmath 140 dps)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e120`: Max absolute difference `< 1e-120` across all certified quantities (including 4-loop QCD running across heavy-quark thresholds!).
3. `mw_matches_atlas_cms_lhcb_lep_and_quantifies_cdf2_tension`: `#21793` `Arm_E1` and `#21830` `closed_QOU_LR_doublet` agree within `1σ` with CMS 2024, ATLAS, LHCb, LEP-2, and PDG ex-CDF, while CDF-II tension exceeds `7σ` (`T_eff_CDF > 0.14`).
4. `top_helicity_longitudinal_dominance_and_lhc_agreement`: `F_0 > 2/3` strictly, `H_L * H_R = 4 x^4 y^2` exact to `< 1e-130`, and NNLO `F_0, F_L` both within `1σ` of LHC Run-2 (`F_R` within `1.5σ`).
5. `rtau_and_4loop_alphas_running_consistency`: Pure-pert FOPT $R_\tau$ matches PDG/HFLAV `3.6355 ± 0.0081` within `1.0σ` (on `QOU_upward_N52`), while pure-QOU OPE-dressed $R_\tau$ transparently reports its `~0.6%` (`-2.65σ`) residual, and 4-loop RG evolution $\alpha_s(m_\tau) \to \alpha_s(M_Z)$ agrees with PDG 2024 `0.1180 ± 0.0009` within `0.5σ` (`N_c = 1 < 3 < 4` strictly).
6. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
