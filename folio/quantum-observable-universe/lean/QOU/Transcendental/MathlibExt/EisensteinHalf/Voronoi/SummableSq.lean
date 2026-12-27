import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.NormKerLe

/-!
# Voronoi's formula at spectral parameter ½: `summable_sq`

A step of `Voronoi`.

Archimedean step: T2 summable_sq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

section
variable {c : ℂ} (hc : 0 < c.re)
include hc

omit hc in
theorem summable_sq : Summable fun m : ℕ => 1 / ((m : ℝ) + 1) ^ 2 := by
  have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
  exact this.congr fun n => by push_cast; rfl

end

end MathlibExt.EisensteinHalf
