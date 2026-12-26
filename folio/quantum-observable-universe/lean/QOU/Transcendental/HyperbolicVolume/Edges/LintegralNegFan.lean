import QOU.Transcendental.HyperbolicVolume.Edges.LintegralPosFan

set_option autoImplicit false

/-!
# Edge functions of a fan: `lintegral_negFan`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Edges`.

Archimedean step: T3 `lintegral_negFan`
-/

open MeasureTheory Set Complex
open scoped Real

namespace QOU.HyperbolicVolume

/-- `∫ h` over the open negative fan on an arc `2θ ∈ (0, 2π)`: it is the positive fan of the
complementary arc, so it contributes `Л(π − θ)` when `θ > π/2`. -/
theorem lintegral_negFan {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hπ : θ < π) :
    ∫⁻ w in negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)),
        heightDensity o R w
      = if π / 2 < θ then
          ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * (π - θ)) / 2) else 0 := by
  have hK : cross ((o + R * exp ((α : ℝ) * I)) - o) ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o)
      = R ^ 2 * Real.sin (2 * θ) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, cross_exp]; congr 2; ring
  split_ifs with hθ
  · rw [negFan_eq_posFan]
    have he : exp (((α + 2 * θ) + 2 * (π - θ) : ℝ) * I) = exp ((α : ℝ) * I) := by
      have : (((α + 2 * θ) + 2 * (π - θ) : ℝ) : ℂ) * I = (α : ℂ) * I + 2 * π * I := by
        push_cast; ring
      rw [this, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
    rw [← he, lintegral_posFan hR (by linarith) (by linarith), if_pos (by linarith)]
  · have hKge : 0 ≤ R ^ 2 * Real.sin (2 * θ) := by
      apply mul_nonneg (by positivity)
      exact Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by push_neg at hθ; linarith)
    have hempty : negFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) = ∅ := by
      ext w
      simp only [negFan, mem_setOf_eq, mem_empty_iff_false, iff_false, not_and, not_lt]
      intro a b
      rw [cross_edge o, hK]; linarith
    rw [hempty, Measure.restrict_empty, lintegral_zero_measure]

end QOU.HyperbolicVolume
