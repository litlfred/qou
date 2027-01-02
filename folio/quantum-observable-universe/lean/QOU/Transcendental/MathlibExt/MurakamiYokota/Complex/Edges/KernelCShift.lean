import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Edges.InterpCNormLe

/-!
# The other edges of the contour: `kernelC_shift`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `kernelC_shift`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth

namespace MathlibExt.MurakamiYokota

theorem kernelC_shift {h : ℂ} (h0 : h ≠ 0) (n : ℕ) (s : ℂ) :
    exp (2 * Real.pi * I * (n * h + s) / h) = exp (2 * Real.pi * I * s / h) := by
  rw [show 2 * Real.pi * I * (n * h + s) / h =
    2 * Real.pi * I * s / h + (n : ℂ) * (2 * Real.pi * I) by field_simp; ring]
  exact Complex.exp_periodic.nat_mul n _

end MathlibExt.MurakamiYokota
