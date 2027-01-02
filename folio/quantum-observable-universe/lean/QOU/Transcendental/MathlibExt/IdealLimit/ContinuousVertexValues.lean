import QOU.Transcendental.MathlibExt.IdealLimit.TendstoCornerScale

/-!
# The volume integral when the vertices go to the boundary, step 20 of 21: `continuous_vertexValues`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.continuous_vertexValues`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The ten values are continuous functions of the vertices. -/
theorem continuous_vertexValues : Continuous (vertexValues : (Fin 4 → Fin 4 → ℝ) → Fin 10 → ℝ) := by
  unfold vertexValues detForm polarForm
  refine continuous_pi fun i => ?_
  fin_cases i <;> simp only [Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;> fun_prop

end MathlibExt.GeneralLinear
