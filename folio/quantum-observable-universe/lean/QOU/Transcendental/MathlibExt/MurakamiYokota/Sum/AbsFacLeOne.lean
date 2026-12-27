import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum.AbsCosSubCosLe

/-!
# The Habiro-Le sum of the figure-eight knot on the unit circle: `abs_fac_le_one`

A step of `Sum`.

Archimedean step: T3 abs_fac_le_one
-/

set_option autoImplicit false

open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)

namespace MathlibExt.MurakamiYokota

/-- The early factors have absolute value at most `1`. -/
theorem abs_fac_le_one {t : ℝ} {N j : ℕ} (h0 : 0 ≤ 2 * Real.pi * t) (h1 : 2 * Real.pi * t ≤ 1)
    (h2 : 0 ≤ 2 * Real.pi * (1 - t) * (j + 1) / N) (h3 : 2 * Real.pi * (1 - t) * (j + 1) / N ≤ 1) :
    |fac t N j| ≤ 1 := by
  have h4 := Real.one_sub_sq_div_two_le_cos (x := 2 * Real.pi * t)
  have h5 := Real.one_sub_sq_div_two_le_cos (x := 2 * Real.pi * (1 - t) * (j + 1) / N)
  have h6 := Real.cos_le_one (2 * Real.pi * t)
  have h7 := Real.cos_le_one (2 * Real.pi * (1 - t) * (j + 1) / N)
  have h8 : (2 * Real.pi * t) ^ 2 ≤ 1 := pow_le_one₀ h0 h1
  have h9 : (2 * Real.pi * (1 - t) * (j + 1) / N) ^ 2 ≤ 1 := pow_le_one₀ h2 h3
  rw [fac, abs_le]
  constructor <;> linarith

end MathlibExt.MurakamiYokota
