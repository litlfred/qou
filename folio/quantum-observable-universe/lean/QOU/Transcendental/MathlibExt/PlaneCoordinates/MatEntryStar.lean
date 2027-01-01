import QOU.Transcendental.MathlibExt.PlaneCoordinates.MatEntryMul

/-!
# Operators on the plane in coordinates, step 3 of 12: `matEntry_star`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_star`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The entries of the adjoint. -/
theorem matEntry_star (a : Plane) (i j : Fin 2) : matEntry (star a) i j = star (matEntry a j i) := by
  have h := ContinuousLinearMap.adjoint_inner_right (op a) (EuclideanSpace.single i 1) (EuclideanSpace.single j 1)
  rw [EuclideanSpace.inner_single_left, map_one, one_mul, ← inner_conj_symm, EuclideanSpace.inner_single_left,
    map_one, one_mul] at h
  exact h

end MathlibExt.GeneralLinear
