import QOU.Transcendental.MathlibExt.PlaneCoordinates.OpApplyEq

/-!
# Operators on the plane in coordinates, step 2 of 12: `matEntry_mul`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_mul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The entries of a product. -/
theorem matEntry_mul (a b : Plane) (i j : Fin 2) : matEntry (a * b) i j = matEntry a i 0 * matEntry b 0 j + matEntry a i 1 * matEntry b 1 j :=
  op_apply_eq a (op b (EuclideanSpace.single j 1)) i

end MathlibExt.GeneralLinear
