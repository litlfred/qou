import QOU.Transcendental.MathlibExt.PlaneCoordinates.OpTraceEq

/-!
# Operators on the plane in coordinates, step 8 of 12: `plane_ext`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.plane_ext`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- An operator on the plane is determined by its entries. -/
theorem plane_ext {a b : Plane} (h : ∀ i j, matEntry a i j = matEntry b i j) : a = b := op_ext fun x => PiLp.ext fun i => by
  rw [op_apply_eq, op_apply_eq, h, h]

end MathlibExt.GeneralLinear
