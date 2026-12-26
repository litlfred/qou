# Audit Note: Non-Circular `F4` 1-Loop `δ_1 = h_0² / (6 π)`, Trilinear Higgs `λ_3` (`κ_λ`), Custodial `ρ_0 = 1` & Electroweak Precision (`m_W`, `Γ_Z`, `S, T, U`)

**Date:** 2026-12-26
**Branch:** `antigravity/fn-f4-ew-precision-mw-stu-lambda3`
**Lean 4 Companion (`12` pure Stage-`T2` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint):**
`folio/quantum-observable-universe/lean/QOU/StandardModel/F4ElectroweakPrecisionAndTrilinearBridge.lean`
**Witness Probe & Certified Witness (`115/105/85-dps` FLINT + mpmath + SymPy, `0` fitted parameters, `selected = "none"`, `fake_retirements = 0`):**
- `computations/standard_model/f4_ew_precision_mw_stu_lambda3_probe.py`
- `computations/standard_model/f4-ew-precision-mw-stu-lambda3.witness.json`

---

## 1. Executive Summary

This audit certifies the non-circular algebraic and precision-electroweak consequences of Open F-Table row **`F4`** (`m_H^{(0)} = [3]_q v / 6`, `λ_Pl = [3]_q² / 72`, and 1-loop Bring–Goldstone shift `δ_1 = h_0² / (6 π)`) coupled to custodial `SU(2)_L × SU(2)_R` symmetry, the Higgs trilinear/quartic self-couplings `(λ_3, λ_4, κ_λ, κ_4)`, the Sirlin on-shell `M_W`–`M_Z`–`Δr` relation, Peskin–Takeuchi oblique `(S, T, U)` parameters, and the `Z`-boson width `Γ_Z`.

No edits are made to `scripts/named-choices-baseline.json` or `intro-named-choices.md`, and **`fake_retirements = 0`**: all pure tree custodial and algebraic identities are proved unconditionally over arbitrary `[CommRing R]` / `[IsStrictOrderedRing R]`, while the continuum 1-loop top/Higgs matching equations and microscopic derivation of `m_H^{(0)} / v = [3]_q / 6` and `δ_1 = h_0² / (6 π)` remain explicitly isolated inside the zero-instance `§3b-cond` structure `F4ElectroweakPrecisionContinuumPremise`.

---

## 2. Certified Stage-`T2` Algebraic Theorems (`12` Theorems)

| # | Lean Theorem | Core Structural Result |
|---|---|---|
| 1 | `f4_unified_six_tree_to_loop_proportionality` | The SAME custodial Casimir trace `C_Φ = Tr_Φ(C_2^V) = 6` controls both tree shift `(m_H^{(0)} - m_0)/v = h²/6` and 1-loop `δ_1 = h²/(6π)`, locking them via `π v δ_1 = m_H^{(0)} - m_0` (`2 π m_0 δ_1 = m_H^{(0)} - m_0`) and `36 π² (λ_eff - λ_Pl) = λ_Pl h² (12 π + h²)`. |
| 2 | `f4_trilinear_and_quartic_self_coupling_identities` | Exact cleared Higgs potential self-couplings `λ_3 = 3 m_H² / v`, `λ_4 = 3 m_H² / v²`, `12 λ_3^{(0)} = [3]_q² v`, `12 λ_4^{(0)} = [3]_q²`, `O(4)` excess `12 (λ_3^{(0)} - λ_3^{(cl)}) = h² (6 + h²) v`, and 1-loop `432 π² λ_3^{(1)} = [3]_q² (6 π + h²)² v`. |
| 3 | `f4_dim6_qh_potential_six_to_one_lock` | Expanding the unique custodial-preserving dimension-6 operator `Q_H = (H†H)³` around the tadpole minimum `4 μ² = 4 λ v² + 3 c_6 v⁴` proves the exact universal **`6 : 1` lock `κ_4 - 1 = 6 (κ_λ - 1)`** (`c_6 = 0 ↔ κ_λ = 1 ↔ κ_4 = 1`, `0 < c_6 ↔ 1 < κ_λ`). |
| 4 | `f4_kappa_lambda_candidate_strict_hierarchy` | Strict global ordering of all six zero-fit `κ_λ` hypotheses (`9/[3]_q² < 1 < (1 + δ_1)² < [3]_q/3 < [3]_q²/9 < 1 + h²`) for every `q > 1`, `h² < 3`, `π > 3`. |
| 5 | `f4_custodial_bidoublet_rho_zero_one_and_triplet_nogo` | Proves `M_W² = M_Z² c_W²` (`ρ_0 = 1`, `T_{tree} = 0`) identically for the custodial bidoublet `Φ = diag(v_1, v_2)` and exact triplet defect `4 (M_Z² c_W² - M_W²) = 2 g_2² v_T²` (`ρ_0 = 1 ↔ v_T = 0`; `v_T ≠ 0 → ρ_0 < 1`). |
| 6 | `f4_ew_sirlin_f1_vev_and_oblique_dr_stu_bridge` | Couples `F1`'s `v_weak` (`A_0² = π α_0 v²`) to Sirlin's equation and proves exact cleared `4 s_W⁴ Δ(Δr)_{STU} = α (2 s_W² S - 4 s_W² c_W² T - (c_W² - s_W²) U)` with certified signs (`T > 0, U > 0` raise `M_W`; `S > 0` lowers `M_W`). |
| 7 | `f4_veltman_top_rho_and_m_h_screening_signs` | Proves strict positivity & `m_t`-monotonicity of `16 π² v² Δρ_t = 3 m_t²`, Quadrant-IV slope `4 c_W² ΔT_H + 9 ΔS_H = 0`, and exact **`-11 α L_H` Higgs `M_W` screening law** `48 π (c_W² - s_W²) dMW2_H = -11 α L_H` (`L_H > 0 → dMW2_H < 0`). |
| 8 | `f4_ew_precision_noncircular_qou_mz_mw_consistency` | Proves non-circular algebraic closure of `(M_Z², M_W²)` purely from `(α_0, v, c_W, Δr)` without external `M_Z`. |
| 9 | `f4_z_boson_width_polynomial_and_three_eighths_minimum` | Proves 5-flavour + 3-lepton `Z`-width polynomial `W_tot(s) = 6 (160 s² - 120 s + 63)` obeys `80 W_tot(s) = 1200 (8 s - 3)² + 19440 > 0`, achieving its **unique global minimum at `s = 3/8 = sin²θ_W(M_U)`**, and is strictly antitone on `[0, 3/8]`. |
| 10 | `f4_z_width_n_nu_step_and_neutrino_lepton_ceiling` | Proves constant `N_ν` step `+18` and exact universal ceiling `2 (8 s² - 4 s + 1) = 1 + (4 s - 1)² ≥ 1` (`Γ_ν / Γ_ℓ ≤ 2`, equality iff `s = 1/4`). |
| 11 | `f4_ew_precision_and_trilinear_conditional_capstone` | Discharges the unified `F4` tree-to-loop + Veltman top identities under `F4ElectroweakPrecisionContinuumPremise` (`0` global instances). |
| 12 | `f4_ew_precision_nonvacuity_witness_int` | Constructive `ℤ` witness inhabiting `F4ElectroweakPrecisionContinuumPremise` at `(1, 1, 1, 6, 3, 3, 3, 0, 24, 3)`. |

---

## 3. Certified 115/105/85-dps Quantitative Findings & HL-LHC / FCC-hh Falsifiers

All upstream numerical inputs are strictly pure-QOU (proton-pinned `q_0`, canonical three-calibration `m_p`, Form C `α_0`, `N12` `cos θ_W`, `F5` `sin²θ_eff^l`, QOU `m_t` and `Δr`). Dual-engine agreement between 115-dps `flint.arb` and 105-dps `mpmath` (`with mp.workdps(105):`) is **`3.17 × 10⁻¹⁰⁴`**, and all `20/20` SymPy Stage-`T2` polynomial defects are exact `0`.

### 3.1 `F4` Higgs Mass, `δ_1 = h_0² / (6 π)`, & Trilinear/Quartic Self-Coupling Falsifiers
- `m_0 = v / 2 = 123.1098 GeV`, `m_H^{(0)} = [3]_{q_0} v / 6 = 124.9034 GeV`, `δ_1 = h_0² / (6 π) = 0.00231868` (`+0.2319%`), `m_H^{(1)} = 125.1930 GeV` (`-0.064 σ` post-hoc vs PDG 2024 `125.20 ± 0.11 GeV`).
- `λ_Pl = 0.128669`, `λ_eff = λ_Pl (1 + δ_1)² = 0.129266`, `λ_3^{(1)} = 3 m_H^{(1) 2} / v = 190.967 GeV` (`λ_{HHH}^{(1)} = λ_3^{(1)} / 6 = 31.828 GeV`), `λ_4^{(1)} = 0.775596`.
- **Six Zero-Fit `κ_λ` Candidates & Exact `Q_H` `6 : 1` `κ_4` Counterparts (HL-LHC `1σ = ±0.50`, FCC-hh `1σ = ±0.05`):**

| Candidate Hypothesis (`selected = "none"`) | `κ_λ` | `δκ_λ` | `κ_4` (`Q_H` `6:1`) | HL-LHC `|δκ_λ|/0.50` | FCC-hh `|δκ_λ|/0.05` |
|---|---:|---:|---:|---:|---:|
| Classical `O(4)` (`9/[3]_{q_0}²`) | `0.97149` | `-2.851%` | `0.8289` | `0.057 σ` | `0.570 σ` |
| **Canonical QOU `d = 4` custodial (`c_6 = 0`, `M_R ≈ 10¹¹ GeV`)** | **`1.00000`** | **`0.000%`** | **`1.0000`** | **`0.000 σ`** | **`0.000 σ`** |
| 1-loop Bring–Goldstone `(1 + δ_1)²` | `1.00464` | `+0.464%` | `1.0279` | `0.009 σ` | `0.093 σ` |
| Linear Goldstone triplet `[3]_{q_0}/3` | `1.01457` | `+1.457%` | `1.0874` | `0.029 σ` | `0.291 σ` |
| Squared Goldstone triplet `[3]_{q_0}²/9` | `1.02935` | `+2.935%` | `1.1761` | `0.059 σ` | `0.587 σ` |
| Direct `O(h_0²)` skein `1 + h_0²` | `1.04371` | `+4.371%` | `1.2622` | `0.087 σ` | `0.874 σ` |

- **Sharp Falsifier Band:** Minimal `d = 4` custodial QOU predicts `κ_λ = 1 + O(v²/M_R²) = 1 + O(10⁻¹⁸)` and `κ_4 = 1`. Any HL-LHC measurement excluding `κ_λ = 1` (`|κ_λ - 1| > 1.0` at `2σ`), any FCC-hh measurement with `|κ_λ - 1| > 0.10` (`2σ`), or any violation of `κ_4 - 1 = 6 (κ_λ - 1)` in the custodial-preserving `d = 6` sector decisively falsifies minimal custodial QOU.

### 3.2 Electroweak Precision (`ρ_0`, `M_W`, `M_Z`, `S, T, U`, `Γ_Z`)
- **Custodial tree protection:** `ρ_0^{tree} = 1`, `T_{tree} = 0`, `v_T = 0` identically.
- **Non-circular pure-QOU `(M_Z, M_W)` closure (zero external `M_Z` input):** Using QOU `(α_0, v_weak, c_W^{N12}, Δr^{Stage4a})` gives `M_Z = 91.1540 GeV` (`-0.037%` vs LEP `91.1876 GeV`) and `M_W = 80.3256 GeV` (with analytical Sirlin `Δr`, `M_Z = 91.2072 GeV` (`+0.022%`) and `M_W = 80.3724 GeV`). Upstream LEP-`M_Z`-anchored Stage-4a gives `M_W = 80.3671 GeV` (`-0.16 σ` vs PDG 2024 `80.3692 ± 0.0133 GeV`).
- **`F4` 1-loop `δ_1` oblique impact on `M_W`:** Shifting `m_H` from `124.9034 GeV` to `125.1930 GeV` (`L_H = 2 ln(1 + δ_1) = 0.004632`) produces `ΔS_H = +1.229 × 10⁻⁴`, `ΔT_H = -3.559 × 10⁻⁴`, and `ΔM_W^{(δ_1)} = -0.1791 MeV` (`-0.0135 σ` on PDG 2024 `M_W`), proving complete compatibility between `F4`'s `δ_1` shift and electroweak precision.
- **`Z`-boson width & UV minimum:** `W_tot(3/8) = 243` (exact global minimum) rises by `+8.13%` under RG running to `W_tot(s_eff²) = 262.758`; dressed QOU `Γ_Z = 2.49532 GeV` (`-0.077 σ` vs PDG 2024 `2.4955 ± 0.0023 GeV`), and tree `Γ_ν / Γ_ℓ = 1.9892 < 2` obeys the universal ceiling `≤ 2`.

---

## 4. Honest Remaining Open Boundaries (`fake_retirements = 0`)
1. Deriving `m_H^{(0)} / v = [3]_q / 6` and `δ_1 = h_0² / (6 π)` dynamically from the 4D effective action of the custodial bidoublet `Φ = V_0 ⊕ V_1` remains explicitly conditional (`F4ElectroweakPrecisionContinuumPremise`).
2. Continuum 1-loop/2-loop QFT matching formulas for Veltman top `Δρ_t`, Sirlin `Δr`, and `Z`-pole radiative corrections remain explicitly separated from the unconditional pure-ring Stage-`T2` identities.
