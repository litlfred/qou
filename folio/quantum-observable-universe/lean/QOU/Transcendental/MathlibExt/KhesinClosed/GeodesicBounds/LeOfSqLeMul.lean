import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicBounds.GeoENeg

/-!
# Uniform bounds for the solutions of the geodesic equation: `le_of_sq_le_mul`

One step towards `lintegral_two_geodesics`; see `GeodesicBounds.lean`.

Archimedean step: T3 le_of_sq_le_mul
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal MathlibExt.AsymptoticLinking

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

section three

lemma le_of_sq_le_mul {c A z : ℝ} (hc : 0 < c) (hA : 0 ≤ A) (hz : 0 ≤ z)
    (h : c * z ^ 2 ≤ A * z) : z ≤ A / c := by
  rcases hz.eq_or_lt with h0 | h0
  · rw [← h0]; positivity
  · rw [le_div_iff₀ hc]
    refine le_of_mul_le_mul_right ?_ h0
    linarith [pow_two z]

end three

end general

end MathlibExt.KhesinClosed
