import QOU.Transcendental.MathlibExt.MedianSum.Strip.IntegrableOnIoiIffExp

/-!
# Integrals along rays, in logarithmic coordinates

A ray from `0` in the direction `β` is the horizontal line `x + iβ` in the coordinate `ζ = log t`.
A horizontal line of integration can be moved through a strip.

Archimedean step: T2 integrable_bracket
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

theorem integrable_bracket : Integrable fun x : ℝ => (1 + |x|) ^ (-2 : ℝ) := by
  simpa using integrable_one_add_norm (E := ℝ) (μ := volume) (r := 2) (by simp)

end MathlibExt.MedianSum
