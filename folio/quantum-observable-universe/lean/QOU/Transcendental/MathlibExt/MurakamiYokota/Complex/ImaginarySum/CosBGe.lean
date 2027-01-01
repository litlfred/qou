import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.TopAngleBounds

/-!
# The sum for imaginary parameters: `cos_b_ge`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cos_b_ge`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

theorem cos_b_ge (h : TopAngle b y) : 1 / 2 ≤ Real.cos b := by
  obtain ⟨-, -, h1, h2, -, h3, h4⟩ := h.bounds
  norm_num at h3 h4
  rw [← Real.cos_pi_div_three, ← Real.cos_abs b]
  exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith)
    (h.small.trans (by linarith))

end MathlibExt.MurakamiYokota
