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

/-! ## Three-stage hypothesis class, consequences and non-vacuity witness -/

section ThreeStageClass

/-- Projective `sin² θ_W(M_Z)` numerator `3 α₂⁻¹(M_Z)` for three-stage running. -/
def threeStageWeinbergNum {R : Type*} [CommRing R]
    (inv_aU b2_UV L_UV b2_mid L_mid b2_IR L_IR : R) : R :=
  3 * (inv_aU + b2_UV * L_UV + b2_mid * L_mid + b2_IR * L_IR)

/-- Projective `sin² θ_W(M_Z)` denominator `5 α₁⁻¹(M_Z) + 3 α₂⁻¹(M_Z)` for three-stage running. -/
def threeStageWeinbergDen {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR : R) : R :=
  5 * (inv_aU + b1_UV * L_UV + b1_mid * L_mid + b1_IR * L_IR) +
    3 * (inv_aU + b2_UV * L_UV + b2_mid * L_mid + b2_IR * L_IR)

/-- **Three-stage conditional physical-bridge class (`0` global instances).**
The three-stage counterpart of `TwoStageWeinbergThresholdRGClass`, with the infrared stage split
at `M_{H₂}`. It packages:
1. the three-stage projective Georgi–Quinn–Weinberg `(sin2Num, sin2Den)` across
   `(L_UV, L_mid, L_IR)`;
2. the inverse couplings `(invA1, invA2, invA3)` run from `inv_aU` through the Left–Right stage
   `(N_Φ, N_χ, N_Δ)` on `[M_R, M_U]` (scaled log-step `t_UV`), the Standard Model with `NH_mid`
   doublets on `[M_{H₂}, M_R]` (`t_mid`) and the Standard Model with `NH_IR` doublets on
   `[M_Z, M_{H₂}]` (`t_IR`), with the cleared electromagnetic sum `3 invAEM = 5 invA1 + 3 invA2`;
3. the fixed-`ℱt₀₀` cleared neutron decay rate, as in the two-stage class.
Strictly `0` global instances are declared. -/
class ThreeStageWeinbergThresholdRGClass (R : Type*) [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
     Ng_UV NPhi Nchi NDelta t_UV Ng_mid NH_mid t_mid Ng_IR NH_IR t_IR
     invA1 invA2 invA3 invAEM
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : R) : Prop where
  gqw_num : sin2Num = threeStageWeinbergNum inv_aU b2_UV L_UV b2_mid L_mid b2_IR L_IR
  gqw_den : sin2Den =
    threeStageWeinbergDen inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR
  rg_a1 : invA1 = inv_aU + lrBeta1Cleared30 Ng_UV NPhi Nchi NDelta * t_UV
    + smBeta1Cleared30 Ng_mid NH_mid * t_mid + smBeta1Cleared30 Ng_IR NH_IR * t_IR
  rg_a2 : invA2 = inv_aU + lrBeta2Cleared30 Ng_UV NPhi Nchi NDelta * t_UV
    + smBeta2Cleared30 Ng_mid NH_mid * t_mid + smBeta2Cleared30 Ng_IR NH_IR * t_IR
  rg_a3 : invA3 = inv_aU + smBeta3Cleared30 Ng_UV * t_UV + smBeta3Cleared30 Ng_mid * t_mid
    + smBeta3Cleared30 Ng_IR * t_IR
  em_sum : 3 * invAEM = 5 * invA1 + 3 * invA2
  rate_00 : gamma00 = superallowedRateCleared K vUdSq onePlusDRV
  rate_n : gammaN = neutronRateCleared K fC vUdSq onePlusDOut onePlusDRV lam

/-- **Consequences of any three-stage instance.** Under `[ThreeStageWeinbergThresholdRGClass ...]`:
1. the projective Weinberg combination is `−15 Σ_s (b_{1,s} − b_{2,s}) L_s`
   (`gqw_three_stage_threshold_identity`);
2. the minimal-SM coupling triangle is
   `−(13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV − 1320 (NH_mid − 1) t_mid − 1320 (NH_IR − 1) t_IR`,
   whatever the generation counts on each stage;
3. with the electromagnetic sum, `218 invA3` is fixed by `invA2`, `invAEM` and that shift;
4. the fixed-`ℱt₀₀` neutron-rate relation. -/
theorem threeStageWeinbergThresholdRG_consequences {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
     Ng_UV NPhi Nchi NDelta t_UV Ng_mid NH_mid t_mid Ng_IR NH_IR t_IR
     invA1 invA2 invA3 invAEM
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : R)
    [h : ThreeStageWeinbergThresholdRGClass R
      inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
      Ng_UV NPhi Nchi NDelta t_UV Ng_mid NH_mid t_mid Ng_IR NH_IR t_IR
      invA1 invA2 invA3 invAEM
      K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN] :
    8 * sin2Num - 3 * sin2Den =
      -15 * ((b1_UV - b2_UV) * L_UV + (b1_mid - b2_mid) * L_mid + (b1_IR - b2_IR) * L_IR) ∧
    sm1Triangle invA1 invA2 invA3 =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
        - 1320 * (NH_mid - 1) * t_mid - 1320 * (NH_IR - 1) * t_IR ∧
    218 * invA3 = (402 * invA2 - 69 * invAEM) -
      (13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
        - 1320 * (NH_mid - 1) * t_mid - 1320 * (NH_IR - 1) * t_IR ∧
    2 * gammaN = fC * onePlusDOut * (1 + 3 * lam ^ 2) * gamma00 := by
  have htri : sm1Triangle invA1 invA2 invA3 =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV
        - 1320 * (NH_mid - 1) * t_mid - 1320 * (NH_IR - 1) * t_IR := by
    rw [h.rg_a1, h.rg_a2, h.rg_a3]
    unfold sm1Triangle lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
      smBeta3Cleared30
    ring
  refine ⟨?_, htri, ?_, ?_⟩
  · rw [h.gqw_num, h.gqw_den]
    unfold threeStageWeinbergNum threeStageWeinbergDen
    exact gqw_three_stage_threshold_identity inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid
      b1_IR b2_IR L_IR _ _ rfl rfl
  · have hem := h.em_sum
    unfold sm1Triangle at htri
    linear_combination htri + 23 * hem
  · rw [h.rate_n, h.rate_00]
    unfold neutronRateCleared superallowedRateCleared
    ring

/-- **Two doublets above `M_{H₂}`, one below, for any instance.** With one generation count `Ng`
on all three stages, `NH_mid = 2` and `NH_IR = 1`, the coupling triangle of the instance is
`−(13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ) t_UV − 1320 t_mid`; this is
`three_stage_triangle_two_doublets_above_MH2` read through the class fields. -/
theorem threeStageWeinbergThresholdRG_two_doublets_above_MH2 {R : Type*} [CommRing R]
    (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
     Ng NPhi Nchi NDelta t_UV t_mid t_IR invA1 invA2 invA3 invAEM
     K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : R)
    [h : ThreeStageWeinbergThresholdRGClass R
      inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
      Ng NPhi Nchi NDelta t_UV Ng 2 t_mid Ng 1 t_IR
      invA1 invA2 invA3 invAEM
      K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN] :
    sm1Triangle invA1 invA2 invA3 =
      -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta) * t_UV - 1320 * t_mid := by
  rw [h.rg_a1, h.rg_a2, h.rg_a3]
  exact three_stage_triangle_two_doublets_above_MH2 inv_aU Ng NPhi Nchi NDelta t_UV t_mid t_IR

/-- **Constructive non-vacuity witness over `ℤ` for `ThreeStageWeinbergThresholdRGClass`.**
Triplet-seesaw Left–Right stage (`Ng = 3, NPhi = 1, Nchi = 0, NDelta = 1`:
`(B₁, B₂, B₃) = (42, −70, −210)`) for `t_UV = 2`, then the Standard Model with two doublets
(`(126, −90, −210)`) for `t_mid = 3`, then with one doublet (`(123, −95, −210)`) for `t_IR = 1`,
from `inv_aU = 1290`: `invA1 = 1875`, `invA2 = 785`, `invA3 = 30`, `invAEM = 3910`,
`sin2Num = 2355`, `sin2Den = 11730`, and `sm1Triangle = −35280 − 3960 = −39240 < 0`. -/
theorem threeStageWeinbergThresholdRG_consistent :
    ∃ (inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
       Ng_UV NPhi Nchi NDelta t_UV Ng_mid NH_mid t_mid Ng_IR NH_IR t_IR
       invA1 invA2 invA3 invAEM
       K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN : ℤ),
      0 < sin2Den ∧ 0 < invA3 ∧ sm1Triangle invA1 invA2 invA3 < 0 ∧
      ThreeStageWeinbergThresholdRGClass ℤ
        inv_aU b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR sin2Num sin2Den
        Ng_UV NPhi Nchi NDelta t_UV Ng_mid NH_mid t_mid Ng_IR NH_IR t_IR
        invA1 invA2 invA3 invAEM
        K fC vUdSq onePlusDOut onePlusDRV lam gamma00 gammaN := by
  refine ⟨1290, 42, -70, 2, 126, -90, 3, 123, -95, 1, 2355, 11730,
          3, 1, 0, 1, 2, 3, 2, 3, 3, 1, 1, 1875, 785, 30, 3910,
          1, 1, 1, 1, 1, 1, 2, 4, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · unfold sm1Triangle; decide
  · exact
      { gqw_num := rfl
        gqw_den := rfl
        rg_a1 := rfl
        rg_a2 := rfl
        rg_a3 := rfl
        em_sum := rfl
        rate_00 := rfl
        rate_n := rfl }

end ThreeStageClass

end QOU.StandardModel.TwoStageWeinbergThreeStageRG
