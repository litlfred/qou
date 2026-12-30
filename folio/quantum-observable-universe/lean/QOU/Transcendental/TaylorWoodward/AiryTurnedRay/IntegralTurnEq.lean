/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.IntegralTurnPrime

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `integral_turn_eq`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the rotated integrals agree -/
theorem integral_turn_eq {θ : ℝ} (h0 : 0 ≤ θ) (hθ : θ < Real.pi / 3) : ∫ v in Ioi (0 : ℝ), turn θ v = ∫ v in Ioi (0 : ℝ), turn 0 v := by
  obtain ⟨K, hK⟩ := exists_turn_le
  have D : ∀ x ∈ Icc 0 θ, HasDerivAt (fun θ => ∫ v in Ioi (0 : ℝ), turn θ v) 0 x := by
    intro x hx
    have ax : |x| ≤ Real.pi / 3 := by rw [abs_of_nonneg hx.1]; linarith [hx.2]
    have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict (Ioi (0 : ℝ))) (𝕜 := ℝ) (x₀ := x)
      (F := fun x (v : ℝ) => turn x v) (F' := fun x (v : ℝ) => I / 3 * ((1 - exp (I * x) * v ^ 3) * turn x v))
      (bound := fun v => K * Real.exp (-1 * v)) (s := Metric.ball x (Real.pi / 3 - θ)) (Metric.ball_mem_nhds x (by linarith))
      (Eventually.of_forall fun x => (continuous_turn x).aestronglyMeasurable) (integrable_turn ax)
      ((integrable_turn' ax).const_mul (I / 3)).aestronglyMeasurable ?_ (integrable_expDecay K)
      (Eventually.of_forall fun v x _ => hasDerivAt_turn x v)
    · refine h.2.congr_deriv ?_
      rw [integral_const_mul, integral_turn' ax, mul_zero]
    · refine (ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun v hv y hy => ?_)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hy
      have ay : |y| ≤ Real.pi / 3 := by rw [abs_le]; constructor <;> linarith [hx.1, hx.2]
      have := (hK y ay v (le_of_lt hv)).1
      rw [norm_mul, norm_div, norm_I, show ‖(3 : ℂ)‖ = 3 by simp]
      linarith [norm_nonneg ((1 - exp (I * y) * v ^ 3) * turn y v)]
  have := constant_of_has_deriv_right_zero (f := fun θ => ∫ v in Ioi (0 : ℝ), turn θ v) (a := 0) (b := θ)
    (fun x hx => (D x hx).continuousAt.continuousWithinAt) (fun x hx => (D x (Ico_subset_Icc_self hx)).hasDerivWithinAt)
  exact this θ ⟨h0, le_rfl⟩

end

end QOU.TaylorWoodward.AiryIntegral
