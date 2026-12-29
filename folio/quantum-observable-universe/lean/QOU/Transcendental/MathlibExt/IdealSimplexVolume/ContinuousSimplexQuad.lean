import QOU.Transcendental.MathlibExt.IdealSimplexVolume.VolKernelLe

/-!
# The volume integral of a simplex in three dimensions, step 5 of 7: `continuous_simplexQuad`

The overview is in `QOU.Transcendental.MathlibExt.IdealSimplexVolume`.

Archimedean step: T3 `MathlibExt.IdealSimplex.continuous_simplexQuad`
-/

set_option autoImplicit false

namespace MathlibExt.IdealSimplex

open MeasureTheory Set

/-- The quadratic form is jointly continuous in the values and the point. -/
theorem continuous_simplexQuad : Continuous fun p : (Fin 10 → ℝ) × (ℝ × ℝ × ℝ) => simplexQuad p.1 p.2 := by
  unfold simplexQuad; fun_prop

end MathlibExt.IdealSimplex
