import QOU.Transcendental.MathlibExt.PlaneCoordinates.MatEntrySmul

/-!
# Operators on the plane in coordinates, step 7 of 12: `opTrace_eq`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.opTrace_eq`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The trace is the sum of the diagonal entries. -/
theorem opTrace_eq (a : Plane) : opTrace a = matEntry a 0 0 + matEntry a 1 1 := by
  rw [opTrace_apply, LinearMap.trace_eq_sum_inner _ (EuclideanSpace.basisFun (Fin 2) ℂ), Fin.sum_univ_two]
  simp only [EuclideanSpace.basisFun_apply, EuclideanSpace.inner_single_left, map_one, one_mul]
  rfl

end MathlibExt.GeneralLinear
