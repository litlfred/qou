# Lean Wave 41 Audit — Zero-Fit Peskin–Takeuchi Electroweak Oblique Parameters ($S, T, U$), 4th-Generation Non-Decoupling & Warsaw $d=6$ SMEFT Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/lean-wave41-peskin-takeuchi-stu-oblique-and-4th-gen-exclusion`
- **Lean Module (Stage `T2`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/PeskinTakeuchiSTUObliqueAnd4thGenBridge.lean` (`13` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint, `TRANS_BOUNDARY_HITS: []`)
- **Producer & Certified Witness:**
  - `computations/standard_model/peskin_takeuchi_stu_oblique_and_4th_gen_probe.py`
  - `computations/standard_model/peskin-takeuchi-stu-oblique-and-4th-gen-bridge.witness.json`
- **Anti-Fit Accounting:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`. All PDG 2024 fit benchmarks are isolated strictly inside `comparison_boundary_experimental`.

---

## 1. Formal Algebraic Structure (Stage `T2` Lean 4.24.0)

All 13 theorems in `PeskinTakeuchiSTUObliqueAnd4thGenBridge.lean` are proved over abstract `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero `ℝ`/`ℂ`/`ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`):

1. **`peskin_takeuchi_jacobian_determinant_positive`**: Proves `c_W^2 - 2 s_W^2 c_W^2 = c_W^2 (c_W^2 - s_W^2) > 0` for `0 < s_W^2 < 1/2 < c_W^2`.
2. **`peskin_takeuchi_exact_linear_inversion_u_zero`** & **`peskin_takeuchi_general_u_extension`**: Exact `(c_W^2 - s_W^2)`-canceling closed-form inversion `α S = 4 (y_1 + s_W^2 y_2)` and `α c_W^2 T = 2 y_1 + y_2` at `U = 0`, plus general-`U` extensions `α (S + U) = 4 (y_1 + s_W^2 y_2)` and `α (4 s_W^2 c_W^2 T + U) = 4 s_W^2 (2 y_1 + y_2)`.
3. **`custodial_t_parameter_veltman_lock`**: From `α T = Δρ`, proves `Δρ = 0 ↔ T = 0` and `0 < Δρ ↔ 0 < T`.
4. **`heavy_chiral_doublet_nondecoupling_s_shift`** & **`fourth_gen_higgs_gluon_fusion_ninefold_enhancement`**: Exact mass-independent 4th-generation shift `3 P ΔS_4th = 2` (`ΔS_4th = 2/(3π) > 0`) and exact `9×` gluon-fusion enhancement `A_tot^2 = 9 A_t^2`.
5. **`heavy_higgs_opposite_sign_slope_lock`**, **`heavy_higgs_trajectory_strict_quadrant_iv`**, and **`correlated_st_ellipse_minor_axis_amplification`**: Exact slope lock `4 c_W^2 ΔT_H + 9 ΔS_H = 0` (`ΔS_H > 0 ∧ ΔT_H < 0`), plus proof that `ρ > 0` strictly amplifies Quadrant-IV exclusions (`u^2 - 2 ρ u v + v^2 > u^2 + v^2`).
6. **`warsaw_dim6_smeft_st_matching_and_u_suppression`** & **`warsaw_cHWB_cHD_sign_dichotomy`**: Exact Warsaw `d = 6` matching (`c_{HWB} > 0 ↔ S > 0`, `c_{HD} > 0 ↔ T < 0`, `U^{(d=6)} = 0`).
7. **`wave41_nonvacuity_int_witness`** & **`wave41_peskin_takeuchi_stu_capstone`**: Non-vacuity `Int` witness and unified capstone package.

---

## 2. Certified 115/85-dps Numerical Results (`flint.arb` 390-bit vs `mpmath` 105-dps)

### 2.1 QOU $(S, T)$ Inversion vs PDG 2024 ($U = 0$: $S = -0.04 \pm 0.10, T = 0.01 \pm 0.12, \rho_{ST} = +0.92$)

| Scenario / Hypothesis | $(S, T)$ | 2D $\chi^2$ / Pull ($\sigma$) | Verdict |
| :--- | :---: | :---: | :--- |
| **QOU Wave 37 + Wave 29 (ex-CDF $M_W$ arm)** | `(+0.00482, +0.01211)` | **`0.152σ`** vs SM `(0, 0)` | Inside PDG ellipse |
| **QOU Wave 37 + Wave 29 (PDG-avg $M_W$ arm)** | `(+0.03352, +0.05345)` | **`0.484σ`** vs SM `(0, 0)` | Inside PDG ellipse |
| **Degenerate 4th Chiral Generation (`T = 0`)** | `(+0.21221, 0)` | $\chi^2 = 43.97$ (**`6.631σ`**) | **Excluded `> 6σ`** (+ `9× gg → H`) |
| **Heavy Higgs `1 TeV` vs QOU `125.193 GeV`** | `(+0.11024, -0.31941)` | **`10.637σ`** (slope `-2.8975`) | **Excluded `> 10σ`** |

### 2.2 Warsaw Dimension-6 SMEFT Bounds (`95% CL`, $U^{(d=6)} = 0$)

| Operator | Marginalized `95% CL` Scale | Single-Operator (`ρ = +0.92`) Scale |
| :--- | :---: | :---: |
| **`Q_{HWB}` ($\leftrightarrow S$)** | $\Lambda / \sqrt{|c_{HWB}|} > 8.152\;\mathrm{TeV}$ | **$> 13.022\;\mathrm{TeV}$** |
| **`Q_{HD}` ($\leftrightarrow -T$)** | $\Lambda / \sqrt{|c_{HD}|} > 4.077\;\mathrm{TeV}$ | **$> 6.512\;\mathrm{TeV}$** |

---

## 3. Literature References

1. M. E. Peskin and T. Takeuchi, *A new constraint on a strongly interacting Higgs sector*, Phys. Rev. Lett. **65** (1990) 964; *Estimation of oblique electroweak corrections*, Phys. Rev. D **46** (1992) 381.
2. B. Grzadkowski, M. Iskrzyński, M. Misiak, and J. Rosiek, *Dimension-Six Terms in the Standard Model Lagrangian*, JHEP **10** (2010) 085 [`arXiv:1008.4884`].
3. R. L. Workman et al. / S. Navas et al. (Particle Data Group), *Review of Particle Physics — Electroweak Model and Constraints on New Physics*, Phys. Rev. D **110** (2024) 030001.
4. O. Eberhardt et al., *Impact of a Higgs boson at a mass of 126 GeV on the standard model with three and four fermion generations*, Phys. Rev. Lett. **109** (2012) 241802 [`arXiv:1209.1101`].
