import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum.AbsFacLe

/-!
# The Habiro-Le sum of the figure-eight knot on the unit circle: `abs_cos_sub_cos_le`

A step of `Sum`.

Archimedean step: T3 abs_cos_sub_cos_le
-/

set_option autoImplicit false

open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)

namespace MathlibExt.MurakamiYokota

theorem abs_cos_sub_cos_le (x y : ℝ) : |Real.cos x - Real.cos y| ≤ |x - y| := by
  rw [Real.cos_sub_cos, abs_mul, abs_mul, abs_neg, abs_two]
  have h1 := Real.abs_sin_le_one ((x + y) / 2)
  have h2 : |Real.sin ((x - y) / 2)| ≤ |x - y| / 2 := by
    refine (Real.abs_sin_le_abs).trans (le_of_eq ?_)
    rw [abs_div, abs_two]
  nlinarith [abs_nonneg (Real.sin ((x - y) / 2)), abs_nonneg (Real.sin ((x + y) / 2))]

end MathlibExt.MurakamiYokota
