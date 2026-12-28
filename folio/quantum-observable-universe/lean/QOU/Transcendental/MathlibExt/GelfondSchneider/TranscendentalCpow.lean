import QOU.Transcendental.MathlibExt.GelfondSchneider.TranscendentalExp
import Mathlib.Analysis.SpecialFunctions.Pow.Complex

/-!
# The Gelfond–Schneider theorem for the principal value of the power

Archimedean step: T1 transcendental_cpow
-/

set_option autoImplicit false

namespace MathlibExt.GelfondSchneider

/-- **The Gelfond–Schneider theorem** for the principal value: `a ^ b` is transcendental for `a ≠ 0, 1` algebraic and `b` algebraic and irrational. -/
theorem transcendental_cpow {a b : ℂ} (ha : IsAlgebraic ℚ a) (h0 : a ≠ 0) (h1 : a ≠ 1) (hb : IsAlgebraic ℚ b) (hirr : ∀ r : ℚ, b ≠ r) :
    Transcendental ℚ (a ^ b) := by
  have hL : Complex.log a ≠ 0 := fun h => h1 (by rw [← Complex.exp_log h0, h, Complex.exp_zero])
  rw [Complex.cpow_def_of_ne_zero h0, mul_comm]
  exact transcendental_exp hL (by rwa [Complex.exp_log h0]) hb hirr

end MathlibExt.GelfondSchneider
