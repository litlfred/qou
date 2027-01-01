import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum.ColoredJones41EqRealJones

/-!
# The Habiro-Le sum of the figure-eight knot on the unit circle: `abs_fac_le`

A step of `Sum`.

Archimedean step: T3 abs_fac_le
-/

set_option autoImplicit false

open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)

namespace MathlibExt.MurakamiYokota

theorem abs_fac_le (t : ℝ) (N j : ℕ) : |fac t N j| ≤ 4 := by
  rw [fac, abs_le]
  constructor <;> linarith [Real.neg_one_le_cos (2 * Real.pi * t),
    Real.cos_le_one (2 * Real.pi * t),
    Real.neg_one_le_cos (2 * Real.pi * (1 - t) * (j + 1) / N),
    Real.cos_le_one (2 * Real.pi * (1 - t) * (j + 1) / N)]

end MathlibExt.MurakamiYokota
