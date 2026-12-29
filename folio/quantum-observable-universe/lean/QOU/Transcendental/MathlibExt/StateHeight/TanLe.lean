import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The correction term near the lines Re z = ±1

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 tan_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open Set Filter Topology

/-- `δ |tan(πt/2)| ≤ 1` for `0 ≤ t ≤ 1 − δ`. -/
theorem tan_le {t δ : ℝ} (h0 : 0 ≤ t) (hδ : 0 < δ) (h1 : t ≤ 1 - δ) : δ * ‖tan (Real.pi * (t : ℝ) / 2)‖ ≤ 1 := by
  have pi := Real.pi_pos
  have c : δ ≤ Real.cos (Real.pi * t / 2) := by
    have := Real.one_sub_mul_le_cos (x := Real.pi * t / 2) (by positivity) (by nlinarith)
    refine le_trans ?_ this
    rw [show 2 / Real.pi * (Real.pi * t / 2) = t by field_simp]; linarith
  have c0 : 0 < Real.cos (Real.pi * t / 2) := hδ.trans_le c
  rw [show (Real.pi * (t : ℝ) / 2 : ℂ) = ((Real.pi * t / 2 : ℝ) : ℂ) by push_cast; ring, ← ofReal_tan, norm_real,
    Real.tan_eq_sin_div_cos, norm_div, Real.norm_of_nonneg c0.le, mul_div_assoc', div_le_one c0, Real.norm_eq_abs]
  calc _ ≤ δ * 1 := by gcongr; exact Real.abs_sin_le_one _
    _ ≤ _ := by linarith

end Complex.StateHeight
