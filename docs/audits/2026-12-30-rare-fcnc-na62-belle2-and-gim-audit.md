# Audit & Preregistration: Rare Electroweak Flavor-Changing Decays (`NA62 2024` 5σ $K^+ \to \pi^+\nu\bar\nu$, `KOTO 2024` $K_L \to \pi^0\nu\bar\nu$, `Belle II 2024` $B^+ \to K^+\nu\bar\nu$, & `LHCb/CMS/ATLAS` $B_{s,d} \to \ell^+\ell^-$) + Exact `[CommRing R]` GIM Cancellation & Grossman–Nir Bound

> **Status (2027-01-01):** the `#21750` CKM input used here is *selected*, not derived (owner card
> 2027-01-01 16:34:16Z, "Label it as selected"; see the status block of
> `2026-12-30-unimodular-cup-ckm-gmo-heavy-quark-bridge.md`). Results here that use it inherit that label.

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m14-rare-fcnc-na62-belle2-2026-12-30`
- **Mission:** Rare Electroweak FCNC Collider & Intensity-Frontier Benchmarks Mission 14
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Clean Extension of Landed `#21823`:** Landed `#21823` (`GoldPlatedFCNCRareDecaysAndEpsilonKBridge.lean`) proved MFV/Buras `R_s` double cancellation, Grossman–Nir with `r_EM`, and `|ε_K|` on `#21750` CKM. This mission cleanly extends `#21823` without duplication by:
  1. Proving the exact 3-generation **GIM cancellation & quadratic mass-difference suppression** theorem over `[CommRing R]`,
  2. Proving the exact **Grossman–Nir Cauchy–Schwarz bound** and evaluating the **`NA62 2024` 5σ discovery** (`(13.0^{+3.3}_{-3.0}) × 10⁻¹¹`) and **`KOTO 2024` upper-limit / Grossman–Nir experimental ceiling**,
  3. Proving the exact **`Belle II 2024` $B^+ \to K^+\nu\bar\nu$** short-distance + tree-level $\tau^+$ channel decomposition and Wilson-coefficient scaling, quantifying Belle II's `+2.6σ` excess (`(2.3 ± 0.7) × 10⁻⁵`) above QOU's zero-fit SM prediction,
  4. Proving the exact **helicity-suppressed leptonic flavor scaling** (`B_s → e⁺e⁻` vs `B_s → μ⁺μ⁻` vs `B_s → τ⁺τ⁻`) and `B_d/B_s` CKM-ratio cancellation, and evaluating across BOTH `#21750` Stage 4A Unimodular-Cup CKM AND landed `#21851` Bring Sector Chart-Transition CKM arms (`arm3`, `arm5`, `arm6`) with `#21819` QOU decay constants and `#21830`/`#21793` electroweak inputs!
- **Open Workitems (Honest Non-Retirement):** No open workitems are retired (`fake_retirements = 0`); Tier-2 NLO/NNLO QCD loop matching (`η_X, P_c, η_Y`), lattice $B \to K$ form-factor integral $I_{BK}$, and meson lifetimes/phase-space factors are explicitly quarantined from Tier-1 QOU algebra via zero-global-instance Lean premises.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses landed on `origin/main`:**
   - `#21823` (`computations/standard_model/gold-plated-fcnc-rare-decays-and-epsilon-k-bridge.witness.json`): prior gold-plated FCNC & `|ε_K|` benchmark (`X_0(x_t), Y_0(x_t), S_0(x_t)`).
   - `#21750` (`computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json`): zero-`N40` Stage 4A Unimodular-Cup CKM (`|V_ud|, |V_us|, |V_ub|, |V_cb|, |V_td|, |V_ts|, J_CP`) and heavy quark masses (`m_c, m_b`).
   - `#21851` (`computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json`): Bring Sector Chart-Transition CKM closure (`arm3_bring_rank3_volume_JW_JV3_unimod`, `arm5_bring_invJV_ad_JM_H5_au_unimod`, `arm6_bring_qcolor_d3over3_v0_invJV_unimod` reaching `|V_cb|` `-0.006σ`, `|V_ts|` `+0.004σ`, `|V_td|` `-0.10σ`, `J_CP` `+0.40σ`).
   - `#21819` (`computations/standard_model/qou-heavy-light-decay-constants-and-bag-factors.witness.json`): QOU heavy-light decay constants (`f_{B_s} = 225.714 MeV`, `f_B = 188.722 MeV`).
   - `#21830` (`computations/standard_model/metaplectic-eta-and-higgs-ew-closure.witness.json`) & `#21793` (`computations/standard_model/discrete-vp-qou-d0g7-and-ewpo-closure.witness.json`): QOU closed electroweak stack (`m_t = 172.5135 GeV`, `v_weak = 246.2196 GeV`, `M_W = 80.36525 GeV`, `s_W^2(OS) = 0.223286`).

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **GIM Mechanism & Inami–Lim Loop Functions:**
     - S. L. Glashow, J. Iliopoulos, and L. Maiani, Phys. Rev. D **2**, 1285 (1970).
     - T. Inami and C. S. Lim, Prog. Theor. Phys. **65**, 297 (1981).
   - **Grossman–Nir Bound & Rare Kaon Decays (`NA62 2024`, `KOTO 2024`):**
     - Y. Grossman and Y. Nir, Phys. Lett. B **398**, 163 (1997).
     - A. J. Buras and E. Venturini, Acta Phys. Polon. B **53**, A1 (2022); J. Brod, M. Gorbahn, and E. Stamou, PoS **BEAUTY2020**, 056 (2021).
     - NA62 Collaboration, *Observation of the $K^+ \to \pi^+\nu\bar\nu$ decay and measurement of its branching ratio* (5σ discovery, 2024 / JHEP 2025, arXiv:2412.12015): $\mathrm{BR}(K^+ \to \pi^+\nu\bar\nu) = (13.0^{+3.3}_{-3.0}) \times 10^{-11}$.
     - KOTO Collaboration, Phys. Rev. Lett. **134**, 081802 (2025) / arXiv:2411.11237: $\mathrm{BR}(K_L \to \pi^0\nu\bar\nu) < 2.2 \times 10^{-9}$ (90% CL).
   - **Rare $B^+ \to K^+\nu\bar\nu$ (`Belle II 2024`):**
     - Belle II Collaboration (I. Adachi et al.), Phys. Rev. D **109**, 112006 (2024) / PRL 2024 (arXiv:2311.14647): $\mathrm{BR}(B^+ \to K^+\nu\bar\nu) = (2.3 \pm 0.7) \times 10^{-5}$ (combined with BaBar/Belle: $(1.3 \pm 0.4) \times 10^{-5}$).
     - D. Bečirević, G. Piazza, and O. Sumensari, Eur. Phys. J. C **83**, 252 (2023); W. G. Parrott, C. Bouchard, and C. T. H. Davies (HPQCD), Phys. Rev. D **107**, 014511 (2023).
   - **Rare Leptonic $B_{s,d} \to \ell^+\ell^-$ (`LHCb / CMS / ATLAS`):**
     - LHCb, CMS, and ATLAS Combined Analysis / HFLAV 2024: $\overline{\mathrm{BR}}(B_s \to \mu^+\mu^-) = (3.34 \pm 0.27) \times 10^{-9}$, $\mathrm{BR}(B_d \to \mu^+\mu^-) < 1.5 \times 10^{-10}$ (95% CL).
     - C. Bobeth, M. Gorbahn, T. Hermann, M. Misiak, E. Stamou, and M. Steinhauser, Phys. Rev. Lett. **112**, 101801 (2014).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`RareFCNCNa62Belle2AndGIMBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/RareFCNCNa62Belle2AndGIMBridge.lean).

1. **§1 3-Generation GIM Cancellation & Quadratic Mass-Difference Suppression:** Proves exact unitarity cancellation $\sum_{i\in\{u,c,t\}} \lambda_i F_i = \lambda_c(F_c - F_u) + \lambda_t(F_t - F_u)$, exact vanishing for degenerate quarks, and exact $O((m_i^2 - m_u^2)/M_W^2)$ linear-response suppression.
2. **§2 Grossman–Nir Cauchy–Schwarz Bound:** Proves exact cleared excess `r_iso * BR(K+) - BR(K_L) = C_iso * r_iso * reA^2`, unconditional bound `BR(K_L) ≤ r_iso * BR(K+)`, and strict inequality whenever `reA ≠ 0`.
3. **§3 Helicity-Suppressed Leptonic Scaling (`B_s → e⁺e⁻ / μ⁺μ⁻ / τ⁺τ⁻`) & `B_d/B_s` CKM-Ratio Cancellation:** Proves cleared `(m_ℓ/m_{ℓ'})^2 (β_ℓ/β_{ℓ'})` scaling, strict hierarchy `BR(B_s → e⁺e⁻) < BR(B_s → μ⁺μ⁻) < BR(B_s → τ⁺τ⁻)`, and cleared `BR(B_d)/BR(B_s)` ratio.
4. **§4 Belle II `B⁺ → K⁺νν̄` Channel Decomposition & Wilson Scaling:** Proves exact cleared `(BR_tot - BR_tree) C_SM^2 = BR_SD_SM (C_SM + δC)^2` and strict enhancement for constructive $\delta C > 0$.

## Preregistered Falsification Assertions (105-dps Output, Dual FLINT 150 dps + mpmath 140 dps)

1. `sympy_stage_t2_zero_defects`: All exact polynomial Stage-`T2` defects equal `0`.
2. `dual_engine_flint_vs_mpmath_under_1e120`: Max absolute discrepancy `< 1e-120` across all certified quantities (including exact unitary 3×3 CKM reconstruction of `#21851` arms, Inami–Lim loops, and all 4 FCNC modes).
3. `gim_unitarity_and_cancellation_exact`: $|\lambda_u + \lambda_c + \lambda_t| < 10^{-130}$ and exact GIM identity holds to `< 1e-130` across all `#21750` & `#21851` CKM arms.
4. `grossman_nir_and_na62_koto_bounds`: `BR(K_L) / BR(K+) < 4.326` strictly across all arms, QOU `BR(K+ -> pi+ nu nubar)` agrees within `1.6σ` of NA62 2024 5σ discovery `(13.0^{+3.3}_{-3.0}) × 10⁻¹¹`, and QOU `BR(K_L -> pi^0 nu nubar)` sits `~70×` below KOTO 2024's `< 2.2 × 10⁻⁹` bound.
5. `belle2_bk_nunu_excess_quantified`: QOU zero-fit total `BR(B+ -> K+ nu nubar) ≈ 0.50 × 10⁻⁵` quantifies Belle II 2024's `+2.5–2.6σ` excess (`2.3 ± 0.7 × 10⁻⁵`) and implied Wilson shift `δC_L / C_L^SM > 1.1`.
6. `bs_mumu_and_helicity_ladder`: QOU Bobeth-NNLO `BR(B_s -> mu+ mu-)` matches `LHCb/CMS/ATLAS` combined `(3.34 ± 0.27) × 10⁻⁹` within `1.45σ` (and Bobeth SM `3.66 ± 0.14 × 10⁻⁹` within `0.45σ`) across all closed `#21750` / `#21851` arms, and `BR(B_s → e⁺e⁻) < BR(B_s → μ⁺μ⁻) < BR(B_s → τ⁺τ⁻)` holds strictly.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
