import QOU.Transcendental.MathlibExt.MedianSum.Ray

/-!
# The mean of the ray integrals on the two sides of `w`: `norm_cpow_real_le`

A step of `Through`.

Archimedean step: T2 norm_cpow_real_le
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem norm_cpow_real_le (y : ℂ) (p : ℝ) : ‖y ^ (p : ℂ)‖ ≤ ‖y‖ ^ p := by
  simp

end MathlibExt.MedianSum
