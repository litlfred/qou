/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeIntegral.MeasurableRay

set_option autoImplicit false

/-!
# Integration over a cone in the light cone: `slice`
-/

namespace MathlibExt.LightCone

open MeasureTheory Set

open scoped ENNReal

/-- the slice at height `u` in the coordinates of the half-space -/
theorem slice {F : (Fin 4 → ℝ) → ℝ≥0∞} (mF : Measurable F) (h0 : ∀ v, ¬ 0 < form v → F v = 0) {u : ℝ} (hu : 0 < u) :
    ∫⁻ w : ℝ, ∫⁻ z : ℂ, F (back (u, w, z)) = ∫⁻ z : ℂ, ∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (2 * u ^ 3 * t) * F (u • halfRay (z, t)) := by
  have m1 : Measurable fun x : ℝ × ℂ => F (back (u, x.1, x.2)) := mF.comp (continuous_back.measurable.comp (measurable_const.prodMk measurable_id))
  have m2 : Measurable fun x : ℂ × ℝ => F (back (u, x.2, x.1)) := m1.comp measurable_swap
  rw [lintegral_lintegral_swap m1.aemeasurable, lintegral_smul_plane hu m2.lintegral_prod_right', ← lintegral_const_mul]
  · refine lintegral_congr fun z => ?_
    rw [lintegral_height hu (c := ‖z‖ ^ 2) fun w hw => ?_, ← lintegral_const_mul]
    · refine setLIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
      have ht : 0 < t := ht
      dsimp only
      rw [← mul_assoc, ← ENNReal.ofReal_mul (by positivity)]
      congr 2
      · ring
      · funext i
        fin_cases i <;> simp [back, halfRay]
    · refine Measurable.mul (by fun_prop) (mF.comp (continuous_back.measurable.comp (measurable_const.prodMk (Measurable.prodMk (by fun_prop) measurable_const))))
    · refine h0 _ fun this => ?_
      have e : form (back (u, w, u • z)) = u * (w - u * ‖z‖ ^ 2) := by
        rw [Complex.sq_norm, Complex.normSq_apply]; simp [form, back]; ring
      rw [e] at this
      have := (mul_pos_iff_of_pos_left hu).1 this
      linarith
  · exact m2.lintegral_prod_right'.comp (measurable_const_smul u)

end MathlibExt.LightCone
