# Audit Note: Gold-Plated Short-Distance Rare FCNC Decays (`B_s,d → μ⁺μ⁻`, `K⁺ → π⁺νν̄`, `K_L → π⁰νν̄`) & Indirect CP Violation (`|ε_K|`)

- **Date:** 2026-12-30
- **Branch / Scope:** `antigravity/w7-fcnc-rare-decays-and-epsilon-k-bridge` (zero `ACCURACY.md` edits)
- **Lean 4 Companion (Pure Stage-`T2`, locally compiled on Lean `v4.35.0`, `0` errors, `0` warnings, `0` sorry, `lean-best-practices-lint = 0/0/0`):**
  [`folio/quantum-observable-universe/lean/QOU/StandardModel/GoldPlatedFCNCRareDecaysAndEpsilonKBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/GoldPlatedFCNCRareDecaysAndEpsilonKBridge.lean)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` raw float64, `0` quadrature, `|mpmath - flint| < 10⁻⁸⁴`):**
  [`computations/standard_model/gold_plated_fcnc_rare_decays_and_epsilon_k_probe.py`](../../computations/standard_model/gold_plated_fcnc_rare_decays_and_epsilon_k_probe.py)
  [`computations/standard_model/gold-plated-fcnc-rare-decays-and-epsilon-k-bridge.witness.json`](../../computations/standard_model/gold-plated-fcnc-rare-decays-and-epsilon-k-bridge.witness.json)

---

## 1. Literature First

1. **Inami–Lim Short-Distance Box & Penguin Functions:** T. Inami and C. S. Lim, Prog. Theor. Phys. **65** (1981) 297 (`S_0(x_t)`, `Y_0(x_t)`, `X_0(x_t)`).
2. **Grossman–Nir Bound & `K → πνν̄`:** Y. Grossman and Y. Nir, Phys. Lett. B **398** (1997) 163 (`BR(K_L → π⁰νν̄) ≤ 4.3 · BR(K⁺ → π⁺νν̄)`); F. Mescia and C. Smith, Phys. Rev. D **76** (2007) 034017; A. J. Buras, D. Buttazzo, J. Girrbach-Noe, and R. Knegjens, JHEP **11** (2015) 033; NA62 Collaboration (2024), first `5σ` observation `BR(K⁺ → π⁺νν̄) = (13.0 ± 3.0) × 10⁻¹¹`.
3. **Buras `R_s` CKM-Free Double Cancellation & `B_q → μ⁺μ⁻`:** A. J. Buras, Phys. Lett. B **566** (2003) 115; C. Bobeth et al., Phys. Rev. Lett. **112** (2014) 101801; LHCb/CMS/ATLAS combination `BR(B_s → μ⁺μ⁻) = (3.34 ± 0.27) × 10⁻⁹`.
4. **Indirect Kaon CP Violation `|ε_K|`:** J. Brod and M. Gorbahn, Phys. Rev. D **82** (2010) 094026; PDG 2024 `|ε_K| = (2.228 ± 0.011) × 10⁻³`.
5. **Upstream QOU Merged Companions:** PR `#21750` (zero-`N40` Unimodular-Cup CKM `stage4A..4D`), `b-mixing-and-rare-decay-fcnc-bridge` (QOU zero-fit `G_F, M_W, m_t, m_c, f_{B_s}, f_{B_d}, B_{B_s}, B_{B_d}, F_K, B_K, η_B, η_{tt}, η_{cc}, η_{ct}`).

---

## 2. Explicit Tier-1 vs Tier-2 Classification (`fake_retirements = 0`)

| Component | Tier | Status / Derivation Boundary |
| :--- | :--- | :--- |
| Exact MFV ratio `BR(B_s → μ⁺μ⁻)/BR(B_d → μ⁺μ⁻)` & Buras `R_s` double cancellation (`τ_d β_d B_s ΔM_d BR_s = τ_s β_s B_d ΔM_s BR_d`) | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` (`mfv_bq_mumu_ratio_and_buras_Rs_cancellation`). Cancels `C_μ`, `C_box`, `|V_ts/V_td|²`, `(f_s/f_d)²`, and `M_s/M_d` identically. |
| Exact Grossman–Nir bound `κ_+ r_EM BR_L ≤ κ_L BR_+` (strict whenever `A_re ≠ 0`) | **Tier-1 Exact Algebra** | Proved over `[IsStrictOrderedRing R]` (`grossman_nir_cleared_identity`, `grossman_nir_exact_algebraic_bound`). |
| Exact CKM unitarity Jarlskog factorization of `-Im(M_12)` in `|ε_K|` and strict top-quark monotonicity | **Tier-1 Exact Algebra** | Proved over `[CommRing R]` / `[IsStrictOrderedRing R]` (`epsilon_k_jarlskog_unitarity_identity`, `epsilon_k_strict_positivity_and_top_monotonicity`). |
| Zero-`N40` `#21750` Unimodular-Cup CKM (`V_ud, V_us, V_td, V_ts, V_tb, J_CP`) | **Tier-1 QOU Substrate** | Exact proton-pinned `q_0` algebraic outputs (`fitted_parameters = 0`). |
| SM 1-loop Inami–Lim functions (`S_0, Y_0, X_0`), NLO/NNLO QCD RG factors (`η_{tt}, η_{cc}, η_{ct}, η_B, η_X = 0.994, P_c = 0.404`), hadronic bag factors (`B_K, B_{B_q}`), & `K_{l3}` `κ_+, κ_L` | **Tier-2 SM Short-Distance & Hadronic Inputs** | Quarantined cleanly in zero-instance `GoldPlatedFCNCShortDistancePremise` (`§3b-cond`, `fake_retirements = 0`). |

---

## 3. Certified 85-dps Zero-Fit Benchmark Across `#21750` Unimodular-Cup CKM Arms (`selected = "none"`)

| CKM Arm (`selected = "none"`) | `|ε_K|` (`× 10⁻³`, QOU had.) | `|ε_K|` (FLAG `F_K, B_K`) | `BR(B_s → μ⁺μ⁻)` (`× 10⁻⁹`) | `BR(B_d → μ⁺μ⁻)` (`× 10⁻¹⁰`) | `BR(K⁺ → π⁺νν̄)` (`× 10⁻¹¹`) | `BR(K_L → π⁰νν̄)` (`× 10⁻¹¹`) | GN Ratio (`≤ 4.326`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **Exp / SM Benchmark** | `2.228(11)` | `2.228(11)` | `3.34(27)` (SM `3.66(14)`) | SM `1.03(5)` | NA62 `13.0(3.0)` (SM `8.4(1.0)`) | SM `2.94(15)` | `≤ 4.326` |
| `stage2_wave14_unframed` (old) | `1.700` (`-23.68%`) | `1.768` (`-20.63%`) | `3.336` (`-0.02σ`) | `0.827` | `6.630` | `2.825` | `0.426` |
| **`stage4A_unimodular_cup_ribbon_ad`** | **`2.045`** (**`-8.21%`, `2.88×` cut!**) | **`2.127`** (**`-4.55%`**) | **`3.582`** (**`+0.90σ`**) | **`0.992`** (`-0.77σ`) | **`8.266`** (`-0.13σ` SM / `-1.58σ` NA62) | **`2.987`** (**`+0.31σ` SM**) | `0.361` |
| `stage4B_unimodular_cup_asym_ih_ad` | `2.041` (`-8.40%`) | `2.122` (`-4.75%`) | `3.582` (`+0.90σ`) | `0.989` | `8.243` | `2.990` | `0.363` |
| `stage4C_unimodular_cup_p7_non_n40` | `2.045` (`-8.23%`) | `2.126` (`-4.57%`) | `3.582` (`+0.90σ`) | `0.991` | `8.264` | `2.987` | `0.362` |
| `stage4D_raw_cup_Es_plus_rib23` | `2.003` (`-10.08%`) | `2.083` (`-6.50%`) | `3.583` (`+0.90σ`) | `0.986` | `8.221` | `2.888` | `0.351` |

- **Key Takeaways:**
  1. `#21750`'s zero-`N40` Unimodular-Cup CKM cuts the `|ε_K|` residual **`2.88×`** over Wave 14 (`-23.68% → -8.21%` pure QOU hadronic; `-4.55%` isolating QOU's `-1.51%` `F_K` and `-0.86%` `B_K`), with the residual `-4.5%` cleanly traced to `|V_cb|⁴` (`0.0417` vs `0.0422`).
  2. `BR(B_s → μ⁺μ⁻) = 3.582 × 10⁻⁹` (`+0.90σ` vs LHCb/CMS/ATLAS `3.34(27) × 10⁻⁹`, `-0.56σ` vs SM `3.66(14) × 10⁻⁹`) and `BR(B_d → μ⁺μ⁻) = 0.992 × 10⁻¹⁰` (`-0.77σ` vs SM), with exact Buras `R_s` double-cancellation residual `< 10⁻⁹⁰`.
  3. First QOU predictions for `BR(K⁺ → π⁺νν̄) = 8.266 × 10⁻¹¹` (`-0.13σ` vs SM, `-1.58σ` vs NA62 2024 `13.0(3.0) × 10⁻¹¹`) and `BR(K_L → π⁰νν̄) = 2.987 × 10⁻¹¹` (`+0.31σ` vs SM `2.94(15) × 10⁻¹¹`), obeying Grossman–Nir (`0.361 ≪ 4.326`).
