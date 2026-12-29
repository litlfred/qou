import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.CosLast

/-!
# The sum for imaginary parameters: `one_le_cosF`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `one_le_cosF`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- the factors in the middle -/
theorem one_le_cosF (h : TopAngle b y) {x : ℝ} (h0 : 2 * Real.pi - y ≤ x) (h1 : x ≤ y) :
    1 ≤ cosF b x := by
  obtain ⟨a1, a2, -, -, -, a3, a4⟩ := h.bounds
  norm_num at a1 a2 a3 a4
  have : Real.cos x ≤ Real.cos y := by
    rcases le_total x Real.pi with g | g
    · rw [← Real.cos_two_pi_sub y]
      exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) g h0
    · rw [← Real.cos_two_pi_sub y, ← Real.cos_two_pi_sub x]
      exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  rw [cosF]
  linarith [h.cos_eq]

end MathlibExt.MurakamiYokota
