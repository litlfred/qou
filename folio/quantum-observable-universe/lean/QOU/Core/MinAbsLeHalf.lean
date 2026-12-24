import Mathlib.Tactic

/-!
# `min |x| (1 − |x|) ≤ 1/2`

Moved out of `QOU.Transcendental.BraidKnotOctonion.PLParamBiLip` by the per-theorem strangler
(name and namespace unchanged): an order fact on the reals.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL.Polygon

lemma min_abs_le_half (x : ℝ) : min |x| (1 - |x|) ≤ 1 / 2 := by
  rcases le_total |x| (1 / 2) with h | h
  · exact (min_le_left _ _).trans h
  · exact (min_le_right _ _).trans (by linarith)

end QOU.MathlibExt.PL.Polygon
