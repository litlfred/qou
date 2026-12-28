import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.SumFBounds
import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum.AbsCosSubCosLe
import MathlibExt.NearestInteger

/-!
# The largest partial product: `distZ_eq`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `distZ_eq`
-/

set_option autoImplicit false

open Filter Topology Set

open MathlibExt.NearestInteger

namespace MathlibExt.MurakamiYokota

/-- `N |b| / (2π + b)` and `N · 2π / (2π + b)` have the same distance to the integers. -/
theorem distZ_eq {b : ℝ} (hθ : 0 < 2 * Real.pi + b) (N : ℕ) :
    distZ (|b| / ((2 * Real.pi + b) / N)) = distZ (N * (2 * Real.pi / (2 * Real.pi + b))) := by
  have e : b / ((2 * Real.pi + b) / N) = ((N : ℤ) : ℝ) - N * (2 * Real.pi / (2 * Real.pi + b)) := by
    rw [div_div_eq_mul_div]; push_cast; field_simp; ring
  rcases abs_cases b with ⟨h, -⟩ | ⟨h, -⟩ <;> rw [h]
  · rw [e, distZ_int_sub]
  · rw [neg_div, distZ_neg, e, distZ_int_sub]

end MathlibExt.MurakamiYokota
