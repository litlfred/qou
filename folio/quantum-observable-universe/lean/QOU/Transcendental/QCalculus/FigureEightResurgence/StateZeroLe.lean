import QOU.Transcendental.QCalculus.FigureEightResurgence.StateEqLine
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelSaddleLine
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The state integral at `ζ = 0` for real `b`

One step of the chain in `FigureEightResurgence.lean`.

Integrate over the line through the saddle.

Archimedean step: T3 state_zero_le
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- **The state integral at `ζ = 0` is at most a multiple of `e^{−V/(2πb²)}`** for `0 < b ≤ 1`. -/
theorem state_zero_le {G : ℂ → ℂ → ℂ} (hG : IsState G) {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1) :
    ‖nrm b * G 0 b‖ ≤ 60 * Real.exp (-(volR / b ^ 2)) := by
  obtain ⟨h, hh⟩ : ∃ h, h = (1 / 3 + b ^ 2) / (2 * b) := ⟨_, rfl⟩
  have Q : ((b : ℂ) + (b : ℂ)⁻¹).re = b + b⁻¹ := by rw [← ofReal_inv, add_re, ofReal_re, ofReal_re]
  have e2 : 2 * b * h = 1 / 3 + b ^ 2 := by rw [hh]; field_simp
  rw [state_eq_line hG (by simpa using hb) (h := h) (by rw [hh]; positivity) (by
    rw [Q, zero_re, abs_zero, hh, show (b + b⁻¹) / 2 - (1 / 3 + b ^ 2) / (2 * b) = 1 / (3 * b) by field_simp; ring]
    positivity), Complex.Faddeev.lineState, ← integral_const_mul]
  have i : Integrable fun y : ℝ => 2 * Real.exp (-(volR / b ^ 2)) * Real.exp (-(1 / 15 * |y|)) :=
    (RamanujanMaster.integrable_exp_neg_mul_abs (by norm_num)).const_mul _
  refine (norm_integral_le_of_norm_le i (Eventually.of_forall fun y => ?_)).trans (le_of_eq ?_)
  · have := kernel_saddle_line hb hb1 y (w := h + y * I) (by
      have : (2 * b * h : ℂ) = 1 / 3 + b ^ 2 := by
        have := congrArg (fun x : ℝ => (x : ℂ)) e2
        push_cast at this; exact this
      push_cast; linear_combination this)
    rwa [show |y| / 15 = 1 / 15 * |y| by ring] at this
  · rw [integral_const_mul, integral_comp_abs (f := fun x : ℝ => Real.exp (-(1 / 15 * x)))]
    have := integral_exp_mul_Ioi (a := -(1 / 15)) (by norm_num) 0
    simp only [neg_mul, mul_zero, Real.exp_zero] at this
    rw [this]; ring

end QOU.QCalculus.FigureEightResurgence
