import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ImaginarySum.SumFBounds
import QOU.Transcendental.MathlibExt.MurakamiYokota.Sum.AbsCosSubCosLe

/-!
# The largest partial product: `distZ_int_sub`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `distZ_int_sub`
-/

set_option autoImplicit false

open Filter Topology Set

namespace MathlibExt.MurakamiYokota

/-- The distance to the nearest integer. -/
noncomputable def distZ (x : ℝ) : ℝ := |x - round x|

theorem distZ_int_sub (n : ℤ) (x : ℝ) : distZ (n - x) = distZ x := by
  refine le_antisymm ?_ ?_
  · refine (round_le _ (n - round x)).trans (le_of_eq ?_)
    rw [distZ, ← abs_neg (x - round x)]; congr 1; push_cast; ring
  · refine (round_le _ (n - round ((n : ℝ) - x))).trans (le_of_eq ?_)
    rw [distZ, ← abs_neg ((n : ℝ) - x - _)]; congr 1; push_cast; ring

end MathlibExt.MurakamiYokota
