import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MassTheory.FormCTwoLoopIndependence.DeltaB3NoEvenExtension

/-!
# `FormCTwoLoopIndependence`: `formCCoeff_no_even_extension`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`.

Archimedean step: T3 formCCoeff_no_even_extension
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open Filter Topology
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- **Nor has the two-loop coefficient itself.** -/
theorem formCCoeff_no_even_extension :
    ¬ ∃ F : ℝ → ℝ, (∀ x, F (-x) = F x) ∧ DifferentiableAt ℝ F 0 ∧
      ∃ ε > 0, ∀ x, 0 < x → x < ε → F x = formCCoeff (Real.exp x) := by
  have hπ := Real.pi_pos
  have hc : (0 : ℝ) < 1 / (8 * Real.pi) / (Real.pi * firstBetti 4) :=
    div_pos (by positivity) (mul_pos hπ firstBetti_four_pos)
  refine no_even_extension (m := 1 / (8 * Real.pi) / (Real.pi * firstBetti 4))
    (M := 3 * (1 / (8 * Real.pi) / (Real.pi * firstBetti 4)) * (Real.pi ^ 2 / 3)) hc
    (by norm_num : (0 : ℝ) < 1 / 2) fun x h0 h1 => ?_
  obtain ⟨hlo, hup⟩ := deltaB3_exp_bounds h0 h1
  have hq1 : 1 ≤ Real.exp x := Real.one_le_exp h0.le
  have hq2 : Real.exp x ≤ 2 := by
    have h := Real.add_one_le_exp (-x)
    have h' : Real.exp x * Real.exp (-x) = 1 := by rw [← Real.exp_add]; simp
    nlinarith [Real.exp_pos x]
  have hi0 : 0 ≤ (Real.exp x)⁻¹ := by positivity
  have hi1 : (Real.exp x)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hq1
  have e : formCCoeff (Real.exp x) = 1 / (8 * Real.pi) / (Real.pi * firstBetti 4) *
      ((Real.exp x + (Real.exp x)⁻¹) * deltaB3 (Real.exp x)) := by
    unfold formCCoeff habiroNorm; ring
  have hD : 0 ≤ deltaB3 (Real.exp x) := by linarith
  rw [e]
  constructor
  · apply mul_le_mul_of_nonneg_left _ hc.le
    nlinarith
  · rw [mul_comm (3 : ℝ), mul_assoc, mul_assoc]
    apply mul_le_mul_of_nonneg_left _ hc.le
    nlinarith

end QOU.Archimedean.FormCTwoLoopIndependence
