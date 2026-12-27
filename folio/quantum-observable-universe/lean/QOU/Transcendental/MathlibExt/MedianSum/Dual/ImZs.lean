import QOU.Transcendental.MathlibExt.MedianSum.Dual.ExpNegZs

/-!
# Ray integrals of a function with a second expansion at `0`: `im_zs`

A step of `Dual`.

Archimedean step: T2 im_zs
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem im_zs (β s : ℝ) : (zs β s).im = β := by simp [zs]

end MathlibExt.MedianSum
