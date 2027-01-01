import QOU.Transcendental.MathlibExt.PlaneCoordinates.MatEntryOne

/-!
# Operators on the plane in coordinates, step 5 of 12: `matEntry_add`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_add`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The entries of a sum. -/
theorem matEntry_add (a b : Plane) (i j : Fin 2) : matEntry (a + b) i j = matEntry a i j + matEntry b i j := rfl

end MathlibExt.GeneralLinear
