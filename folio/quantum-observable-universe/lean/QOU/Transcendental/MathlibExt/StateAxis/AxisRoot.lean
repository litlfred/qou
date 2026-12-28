import Mathlib.Analysis.Complex.Basic

/-!
# The square root of it

One step towards the state integral with `φ_b^{A+D}` for `b²` on the imaginary axis.

Archimedean step: T3 axis_root
-/

set_option autoImplicit false

namespace Complex.StateAxis


/-- A number `b` with `b² = it`, `t > 0`, is `β(1 + i)` with `2β² = t`. -/
theorem axis_root {t : ℝ} (ht : 0 < t) {b : ℂ} (hb : b ^ 2 = t * I) :
    b = b.re * (1 + I) ∧ 2 * b.re ^ 2 = t := by
  have r := congrArg re hb
  have i := congrArg im hb
  simp [sq] at r i
  have e : b.im = b.re := by
    have h : (b.re - b.im) * (b.re + b.im) = 0 := by linear_combination r
    rcases mul_eq_zero.1 h with h | h
    · linarith
    · have : b.im = -b.re := by linarith
      rw [this] at i r
      have t0 : t = -(2 * b.re ^ 2) := by linarith
      nlinarith
  refine ⟨?_, by rw [e] at i; linarith⟩
  conv_lhs => rw [← re_add_im b, e]
  ring

end Complex.StateAxis
