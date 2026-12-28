import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.OneLeCosF

/-!
# The sum for imaginary parameters: `cosF_nonneg`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cosF_nonneg`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- the nonnegative factors -/
theorem cosF_nonneg {x : ℝ} (h0 : |b| ≤ x) (h1 : x ≤ 2 * Real.pi - (|b|)) : 0 ≤ cosF b x := by
  have hb := abs_nonneg b
  have : Real.cos x ≤ Real.cos (|b|) := by
    rcases le_total x Real.pi with g | g
    · exact Real.cos_le_cos_of_nonneg_of_le_pi hb g h0
    · rw [← Real.cos_two_pi_sub x]
      exact Real.cos_le_cos_of_nonneg_of_le_pi hb (by linarith) (by linarith)
  rw [Real.cos_abs] at this
  rw [cosF]; linarith

end MathlibExt.MurakamiYokota
