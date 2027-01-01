import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.CosFirst

/-!
# The sum for imaginary parameters: `cos_last`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `cos_last`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

variable {b y : ℝ}

/-- the last factors -/
theorem cos_last (h : TopAngle b y) {x : ℝ} (h0 : y ≤ x) (h1 : x ≤ 2 * Real.pi + b) :
    Real.cos y ≤ Real.cos x := by
  obtain ⟨a1, a2, a5, a6, -, a3, a4⟩ := h.bounds
  norm_num at a1 a2 a3 a4
  have e : ∀ z : ℝ, Real.cos z = Real.cos (|2 * Real.pi - z|) := fun z => by
    rw [Real.cos_abs, Real.cos_two_pi_sub]
  rw [e y, e x]
  refine Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) ?_ ?_
  · rw [abs_of_nonneg (by linarith)]; linarith
  · rw [abs_of_nonneg (by linarith : 0 ≤ 2 * Real.pi - y), abs_le]
    constructor <;> linarith

end MathlibExt.MurakamiYokota
