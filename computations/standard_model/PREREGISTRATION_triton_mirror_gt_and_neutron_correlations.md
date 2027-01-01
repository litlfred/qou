# Preregistration — Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$ Atomic-Screened & Koszul-MEC Audit, Light Mirror GT Tower (`A = 3, 6, 11, 15, 17, 19`) + Three-Channel `|V_ud|` Triangulation, and Neutron Beta-Decay Correlations ($a_0, A_0, B_0$)

- **Date:** 2026-12-30
- **Status:** PREREGISTERED (committed prior to probe execution and witness generation)
- **Workitems addressed:** `qou-d0g1`–`qou-d0g4` (`F41`–`F44`, ALL OPEN, `fake_retirements = 0`)
- **Anti-fit & Honesty Protocol:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, dual-engine certification (`python-flint` `arb` `120` dps + `mpmath` `110` dps, `85` output dps, agreement `< 1e-80`), `0` raw `float` literals, `0` SymPy defects, strict Tier-1 vs Tier-2 quarantine.

## 1. Upstream Inputs (Frozen, Zero New Fitting)
1. `q0_proton`, `m_p_GeV`, `alpha_over_4pi`, `one_minus_alpha_s_over_pi`, and `arm0_baseline_sharp_mp_sector5` from `computations/probes/low-q2-f3-chiral-vmd-probe.witness.json`.
2. `K_beta_s` from `computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json`.
3. `m_rho^Koszul` (`arm4_qdim_plus_mpi2`) from `computations/standard_model/self-dual-meson-koszul-squared-mass.witness.json` (`#21804`).
4. Triton Hall–Post $D$-state `eta_D_only = 0.9503827564` (`P_D = 7.4426%`), legacy Chemtob–Rho `delta_MEC = 0.0186028`, and unscreened `f_eff_3H` from `computations/standard_model/tritium-and-mirror-beta-gt-bridge.witness.json`.
5. Frozen peer-PR input `#21750` Unimodular-Cup $|V_{ud}| = 0.974347$ (quarantined by provenance).

## 2. Preregistered Exact Stage-T2 Lean Theorems (`[CommRing R]`, `0 sorry`, `0` custom axioms)
In `folio/quantum-observable-universe/lean/QOU/StandardModel/TritonMirrorGTAndNeutronCorrelationSumRulesBridge.lean`:
1. **Exact Jackson–Treiman–Wyld Neutron Correlation Algebra & Zero-Fierz Test:**
   - Cleared definitions `den(λ) = 1 + 3 λ²`, `a₀`, `A₀`, `B₀` (`den * a₀ = 1 - λ²`, `den * A₀ = -2 λ (λ - 1)`, `den * B₀ = 2 λ (λ + 1)`).
   - **Exact Linear Sum Rule:** `B₀ - A₀ + a₀ = 1` identically for EVERY `λ : R` (`jtw_linear_sum_rule`).
   - **Exact Quadratic Ellipse:** `(A₀ + B₀)² = (1 - a₀)(1 + 3 a₀)` identically for EVERY `λ : R` (`jtw_quadratic_ellipse`).
   - **Exact Fierz Interference Defect:** `(1 + b_F ξ) * (B_obs - A_obs + a_obs - 1) = -b_F ξ`, so `B_obs - A_obs + a_obs = 1 ↔ b_F = 0` when `ξ ≠ 0` (`fierz_sum_rule_defect`).
   - **Exact Signs & Strict Monotonicity for `1 < λ`:** `a₀ < 0`, `A₀ < 0`, `0 < B₀ < 1`, and `a₀, A₀, B₀` are all strictly decreasing in `λ > 1` (`jtw_signs_and_strict_monotonicity`).
2. **Surface-vs-Bulk FCC Quenching Hierarchy for Light Mirror Decays:**
   - Given bulk FCC edge-share `s4` (`[2]_q * s4 = 1`), `q_bulk = 1 - s4² = [3]_q / [2]_q²`, and surface closed-shell `±1` quenching `q_surf = 1 - s4²/2 = (2 [2]_q² - 1) / (2 [2]_q²)` (`2 * q_surf = 1 + q_bulk`):
   - Proves **`3/4 < q_bulk < q_surf < 1`** strictly for every `1 < q`, and exact mirror `ft` ordering `ft_bare < ft_surf < ft_bulk` (`surface_vs_bulk_fcc_quenching_hierarchy`).
3. **Triton `ft` Exact Monotonicity & Screening Factor Separation:**
   - Exact cleared relation `ft_3H * (1 + 3 g_A² r_AV η²) = 2 Ft_bar`, proving strict monotonic decrease of `ft_3H` in both `g_A > 0` and `η > 0` (`triton_ft_strict_mono`).
4. **Honest `fake_retirements = 0` Conditional Premises:**
   - `TritonMECPremise`, `LightMirrorQuenchingPremise`, `NeutronCorrelationFierzPremise` (zero global instances).

## 3. Preregistered Numerical Probe Arms (`selected = "none"`)
1. **Part 1 (Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$):** Evaluate `{D0 K3 bare, D1 Koszul, D3 a1-PCAC} × {M0 D-state only, M1 Koszul K_{W,W*} MEC, M2 Koszul 2*K_{W,W*} MEC, M3 legacy Chemtob-Rho}` against Akulov–Mamyrin `ft_exp = 1129.6 ± 3.0 s` and Lucas–Unterweger `T_{1/2} = 3.8878(7)e8 s` (both unscreened and atomic-screened phase space, isolating the `-1.12%` screening shift!).
2. **Part 2 (Gold-Plated Light Mirror & GT Tower `A = 3, 6, 11, 15, 17, 19` + Three-Channel `|V_ud|` Triangulation):**
   - Compare bare Schmidt, surface FCC `q_surf = 1 - s_4²/2 = 0.87635`, and bulk FCC `q_bulk = Q1 = 0.75270` across `3H, 6He, 11C, 15O, 17F, 19Ne`.
   - Extract `|V_ud|` across Superallowed $0^+ \to 0^+$ (raw & Gorchtein-$Q_1$), Free-Neutron $\tau_n$, and Light Mirror Decays (Severijns 2023 & Falkowski 2021) using QOU Koszul $\Delta_R^V = 0.024530$, comparing against Unimodular-Cup `0.974347`.
3. **Part 3 (Neutron Beta Correlations `a_0, A_0, B_0`):** Evaluate `D0 K3 bare`, `D1 Koszul`, `D3 a1-PCAC` against PERKEO III (`A_0 = -0.11985(21)`), UCNA (`-0.12015(59)`), aSPECT (`a_0 = -0.10430(84)`), and PDG 2024 (`A_0 = -0.11958(21)`, `a_0 = -0.1049(13)`, `B_0 = 0.9807(30)`), certifying the exact sum rule `B_0 - A_0 + a_0 = 1` and quadratic ellipse `(A_0 + B_0)² = (1 - a_0)(1 + 3 a_0)`.

## 4. Falsification & Non-Retirement Criteria
- Dual-engine (`python-flint` vs `mpmath`) discrepancy `< 1e-80`; SymPy defects `= 0`.
- All four workitems `qou-d0g1`–`qou-d0g4` remain **OPEN** (`fake_retirements = 0`).
