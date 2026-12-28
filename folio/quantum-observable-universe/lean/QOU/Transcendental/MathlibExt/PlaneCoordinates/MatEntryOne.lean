import QOU.Transcendental.MathlibExt.PlaneCoordinates.MatEntryStar

/-!
# Operators on the plane in coordinates, step 4 of 12: `matEntry_one`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_one`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The entries of the identity. -/
theorem matEntry_one (i j : Fin 2) : matEntry 1 i j = if i = j then 1 else 0 := by
  change (EuclideanSpace.single j (1 : ℂ) : EuclideanSpace ℂ (Fin 2)) i = _
  rw [EuclideanSpace.single_apply]

end MathlibExt.GeneralLinear
