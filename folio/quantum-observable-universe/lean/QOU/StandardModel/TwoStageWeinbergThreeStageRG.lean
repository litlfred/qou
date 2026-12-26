/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TwoStageWeinbergThresholdRG

set_option autoImplicit false

/-!
# Three-stage Weinberg threshold running: two Higgs doublets only above `M_{H₂}`

Owner tap (2026-12-26, "Recompute with three stages"): the infrared Standard-Model stage of the
two-stage run of `TwoStageWeinbergThresholdRG` is split at the mass `M_{H₂}` of the non-carrier
ultraviolet hook state `H₂`. The run then has three stages, UV first:

* `[M_R, M_U]`: the Left–Right model `(N_Φ, N_χ, N_Δ)`, scaled log-step `t_UV`;
* `[M_{H₂}, M_R]`: the Standard Model with `N_{H,mid}` doublets, scaled log-step `t_mid`;
* `[M_Z, M_{H₂}]`: the Standard Model with `N_{H,IR}` doublets, scaled log-step `t_IR`.

This file proves, over any `[CommRing R]` (ring-first, no division, no fractions, `0 sorry`,
no new axioms, no `Matrix`):

1. `gqw_three_stage_threshold_identity`: the projective Weinberg combination
   `8 𝒩_W − 3 𝒟_W` is `−15 Σ_s (b_{1,s} − b_{2,s}) L_s`, free of the unified coupling.
2. `three_stage_coupling_triangle_shift_law`: the minimal-SM triangle is
   `−(13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV − 1320 (N_{H,mid} − 1) t_mid − 1320 (N_{H,IR} − 1) t_IR`.
3. `three_stage_triangle_two_doublets_above_MH2`: with `N_{H,mid} = 2`, `N_{H,IR} = 1` the Higgs
   term is `−1320 t_mid` alone.
4. `three_stage_vs_two_stage_triangle_shift`: against the two-stage run with `N_H = 2` down to `M_Z`
   over the same total log-step `t_mid + t_IR`, removing the second doublet below `M_{H₂}` raises
   the triangle by exactly `1320 t_IR`.

No measured value enters any statement or proof. The numbers at `q₀` are in
`computations/standard_model/weinberg-three-stage-chiral-threshold.witness.json`.
-/

namespace QOU.StandardModel.TwoStageWeinbergThreeStageRG

open QOU.StandardModel.TwoStageWeinbergThresholdRG

/-- Three-stage projective Weinberg combination: running from `inv_aU` through three stages with
one-loop slopes `(b1_s, b2_s)` over log-intervals `L_s`, the combination `8 𝒩_W − 3 𝒟_W` with
`𝒩_W = 3 u₂`, `𝒟_W = 5 u₁ + 3 u₂` cancels `inv_aU`. -/
theorem gqw_three_stage_threshold_identity {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR u1 u2 : R)
    (h1 : u1 = inv_aU + b1_UV * L_UV + b1_mid * L_mid + b1_IR * L_IR)
    (h2 : u2 = inv_aU + b2_UV * L_UV + b2_mid * L_mid + b2_IR * L_IR) :
    8 * (3 * u2) - 3 * (5 * u1 + 3 * u2) =
      -15 * ((b1_UV - b2_UV) * L_UV + (b1_mid - b2_mid) * L_mid + (b1_IR - b2_IR) * L_IR) := by
  subst h1 h2
  ring

/-- Three-stage minimal-SM coupling-triangle shift law over `[CommRing R]`. -/
theorem three_stage_coupling_triangle_shift_law {R : Type*} [CommRing R]
    (inv_aU Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR : R) :
    sm1Triangle
        (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta1Cleared30 Ng NH_mid * t_mid + smBeta1Cleared30 Ng NH_IR * t_IR)
        (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta2Cleared30 Ng NH_mid * t_mid + smBeta2Cleared30 Ng NH_IR * t_IR)
        (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_mid
          + smBeta3Cleared30 Ng * t_IR) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
        - 1320 * (NH_mid - 1) * t_mid - 1320 * (NH_IR - 1) * t_IR := by
  unfold sm1Triangle lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
    smBeta3Cleared30
  ring

/-- Two doublets above `M_{H₂}` and one below: the Higgs term of the triangle is `−1320 t_mid`. -/
theorem three_stage_triangle_two_doublets_above_MH2 {R : Type*} [CommRing R]
    (inv_aU Ng NPhi Nchi NDelta t_UV t_mid t_IR : R) :
    sm1Triangle
        (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta1Cleared30 Ng 2 * t_mid + smBeta1Cleared30 Ng 1 * t_IR)
        (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta2Cleared30 Ng 2 * t_mid + smBeta2Cleared30 Ng 1 * t_IR)
        (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_mid
          + smBeta3Cleared30 Ng * t_IR) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * t_mid := by
  rw [three_stage_coupling_triangle_shift_law]
  ring

/-- Three-stage versus two-stage (`N_H = 2` down to `M_Z` over `t_mid + t_IR`): the triangle rises
by exactly `1320 t_IR` when the second doublet is removed below `M_{H₂}`. -/
theorem three_stage_vs_two_stage_triangle_shift {R : Type*} [CommRing R]
    (inv_aU inv_aU' Ng NPhi Nchi NDelta t_UV t_mid t_IR : R) :
    sm1Triangle
        (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta1Cleared30 Ng 2 * t_mid + smBeta1Cleared30 Ng 1 * t_IR)
        (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta2Cleared30 Ng 2 * t_mid + smBeta2Cleared30 Ng 1 * t_IR)
        (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_mid
          + smBeta3Cleared30 Ng * t_IR)
      - sm1Triangle
        (inv_aU' + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta1Cleared30 Ng 2 * (t_mid + t_IR))
        (inv_aU' + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta2Cleared30 Ng 2 * (t_mid + t_IR))
        (inv_aU' + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * (t_mid + t_IR)) =
      1320 * t_IR := by
  unfold sm1Triangle lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
    smBeta3Cleared30
  ring

/-- Bundled package of the three-stage identities. -/
theorem three_stage_weinberg_threshold_rg_package {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR
     Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR : R) :
    (8 * (3 * (inv_aU + b2_UV * L_UV + b2_mid * L_mid + b2_IR * L_IR))
        - 3 * (5 * (inv_aU + b1_UV * L_UV + b1_mid * L_mid + b1_IR * L_IR)
          + 3 * (inv_aU + b2_UV * L_UV + b2_mid * L_mid + b2_IR * L_IR)) =
      -15 * ((b1_UV - b2_UV) * L_UV + (b1_mid - b2_mid) * L_mid + (b1_IR - b2_IR) * L_IR)) ∧
    (sm1Triangle
        (inv_aU + lrBeta1Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta1Cleared30 Ng NH_mid * t_mid + smBeta1Cleared30 Ng NH_IR * t_IR)
        (inv_aU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * t_UV
          + smBeta2Cleared30 Ng NH_mid * t_mid + smBeta2Cleared30 Ng NH_IR * t_IR)
        (inv_aU + smBeta3Cleared30 Ng * t_UV + smBeta3Cleared30 Ng * t_mid
          + smBeta3Cleared30 Ng * t_IR) =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
        - 1320 * (NH_mid - 1) * t_mid - 1320 * (NH_IR - 1) * t_IR) :=
  ⟨gqw_three_stage_threshold_identity inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR
      _ _ rfl rfl,
    three_stage_coupling_triangle_shift_law inv_aU Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR⟩

end QOU.StandardModel.TwoStageWeinbergThreeStageRG
