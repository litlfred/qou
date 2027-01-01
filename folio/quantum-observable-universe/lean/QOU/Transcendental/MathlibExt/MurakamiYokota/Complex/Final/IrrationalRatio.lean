import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Final.NormLimitOfLog

/-!
# The theorem for complex parameters: `irrational_ratio`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `irrational_ratio`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

/-- `b/π` and `2π/(2π + b)` are irrational together. -/
theorem irrational_ratio {b : ℝ} (hθ : 0 < 2 * Real.pi + b)
    (h : ∀ r : ℚ, (b * I : ℂ) ≠ Real.pi * I * r) :
    Irrational (2 * Real.pi / (2 * Real.pi + b)) := by
  rintro ⟨q, hq⟩
  have hpi := Real.pi_pos
  have hq0 : (q : ℝ) ≠ 0 := by rw [hq]; positivity
  refine h (2 / q - 2) ?_
  have h1 : b = Real.pi * (2 / q - 2) := by
    rw [hq]; field_simp; ring
  rw [h1]; push_cast; ring

end MathlibExt.MurakamiYokota
