import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.AbsCosFLeOne

/-!
# The sum for imaginary parameters: `cos_first`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cos_first`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- the first factors -/
theorem cos_first (h : TopAngle b y) {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 2 * Real.pi - y) :
    Real.cos y ≤ Real.cos x := by
  obtain ⟨a1, a2, -, -, -, a3, a4⟩ := h.bounds
  norm_num at a1 a2 a3 a4
  rw [← Real.cos_two_pi_sub y]
  exact Real.cos_le_cos_of_nonneg_of_le_pi h0 (by linarith) h1

end MathlibExt.MurakamiYokota
