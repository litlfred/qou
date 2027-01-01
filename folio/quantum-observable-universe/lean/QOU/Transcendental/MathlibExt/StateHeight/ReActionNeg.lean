import QOU.Transcendental.MathlibExt.StateHeight.ReHeightLe

/-!
# The real part of the action at the critical point is negative

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 re_action_neg
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- In the second quadrant `Re action(z) ≤ π Re z Im z/2 < 0` for `(A, D) = (1, 2)`. -/
theorem re_action_neg {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) (h3 : 0 < z.im) : (action 1 2 0 z).re < 0 := by
  have pi := Real.pi_pos
  have h := re_height_le h1 h2
  rw [abs_of_pos h3] at h
  have e : (action 1 2 0 z).re = 3 / 2 * (height z).re - Real.pi / 4 * (z.re * z.im) := by
    rw [action, show ((1 : ℕ) + (2 : ℕ) : ℂ) / 2 * height z - Real.pi * I * ((1 : ℕ) - (2 : ℕ)) / 8 * z ^ 2 +
      Real.pi * I * ((0 : ℝ) : ℂ) * z = ((3 / 2 : ℝ) : ℂ) * height z + ((Real.pi / 8 : ℝ) : ℂ) * (I * z ^ 2) by push_cast; ring,
      add_re, re_ofReal_mul, re_ofReal_mul, sq]
    simp; ring
  have := mul_pos_of_neg_of_neg (mul_neg_of_pos_of_neg pi h2) (neg_lt_zero.2 h3)
  rw [e]; nlinarith

end Complex.StateHeight
