import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Clausen.Cl2PiDivThreePos

/-!
# The maximum of the Clausen function: `neg_Cl_2_lt`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `neg_Cl_2_lt`
-/

set_option autoImplicit false

open Filter Topology Set ClausenFunctionMathlibFiller

namespace MathlibExt.MurakamiYokota

/-- **The growth function at `u = 0`** is `-Cl₂(y)`; its maximum on `[0, 5π/2]` is at `5π/3` and
nowhere else. -/
theorem neg_Cl_2_lt {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 5 * Real.pi / 2) (h : y ≠ 5 * Real.pi / 3) :
    -Cl_2 y < Cl_2 (Real.pi / 3) := by
  have hpi := Real.pi_pos
  rcases le_total y Real.pi with a | a
  · linarith [Cl_2_nonneg h0 a, Cl_2_pi_div_three_pos]
  rcases le_total y (2 * Real.pi) with b | b
  · rw [← QOU.Knot.Cl_2_two_pi_sub]
    exact Cl_2_lt_of_mem (by linarith) (by linarith) fun e => h (by linarith)
  · have e : -Cl_2 y = Cl_2 (2 * Real.pi - y) := (QOU.Knot.Cl_2_two_pi_sub y).symm
    have e2 : Cl_2 (2 * Real.pi - y) = -Cl_2 (y - 2 * Real.pi) := by
      unfold Cl_2
      rw [← tsum_neg]
      refine tsum_congr fun k => ?_
      rw [← neg_div, ← Real.sin_neg]; congr 2; ring
    rw [e, e2]
    linarith [Cl_2_nonneg (by linarith : 0 ≤ y - 2 * Real.pi) (by linarith),
      Cl_2_pi_div_three_pos]

end MathlibExt.MurakamiYokota
