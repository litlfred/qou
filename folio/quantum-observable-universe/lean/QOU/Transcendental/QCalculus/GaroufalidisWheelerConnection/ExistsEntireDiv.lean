import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 2 of 111: `exists_entire_div`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T3 exists_entire_div
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

/-- division at simple zeros -/
theorem exists_entire_div {F D : ℂ → ℂ} (hF : Differentiable ℂ F) (hD : Differentiable ℂ D)
    (h0 : ∀ a, D a = 0 → F a = 0) (h1 : ∀ a, D a = 0 → deriv D a ≠ 0) :
    ∃ H : ℂ → ℂ, Differentiable ℂ H ∧ ∀ a, F a = D a * H a := by
  refine ⟨fun u => if D u = 0 then deriv F u / deriv D u else F u / D u, fun a => ?_, fun a => ?_⟩
  · by_cases ha : D a = 0
    · have dF : DifferentiableAt ℂ (dslope F a) a :=
        ((Complex.differentiableOn_dslope (s := Set.univ) univ_mem).2 hF.differentiableOn).differentiableAt univ_mem
      have dD : DifferentiableAt ℂ (dslope D a) a :=
        ((Complex.differentiableOn_dslope (s := Set.univ) univ_mem).2 hD.differentiableOn).differentiableAt univ_mem
      have hne : dslope D a a ≠ 0 := by rw [dslope_same]; exact h1 a ha
      refine (dF.div dD hne).congr_of_eventuallyEq ?_
      filter_upwards [dD.continuousAt.eventually_ne hne] with u hu
      by_cases hua : u = a
      · subst hua; simp [ha]
      · have e1 : D u = (u - a) * dslope D a u := by
          rw [dslope_of_ne _ hua, slope_def_field, ha]
          rw [sub_zero, mul_div_cancel₀ _ (sub_ne_zero.2 hua)]
        have e2 : F u = (u - a) * dslope F a u := by
          rw [dslope_of_ne _ hua, slope_def_field, h0 a ha]
          rw [sub_zero, mul_div_cancel₀ _ (sub_ne_zero.2 hua)]
        have : D u ≠ 0 := by rw [e1]; exact mul_ne_zero (sub_ne_zero.2 hua) hu
        simp only [this, if_false, Pi.div_apply]
        rw [e1, e2, mul_div_mul_left _ _ (sub_ne_zero.2 hua)]
    · refine ((hF a).div (hD a) ha).congr_of_eventuallyEq ?_
      filter_upwards [(hD a).continuousAt.eventually_ne ha] with u hu
      simp [hu]
  · by_cases ha : D a = 0
    · simp [ha, h0 a ha]
    · simp [ha, mul_div_cancel₀]

end QOU.QCalculus.GaroufalidisWheelerConnection
