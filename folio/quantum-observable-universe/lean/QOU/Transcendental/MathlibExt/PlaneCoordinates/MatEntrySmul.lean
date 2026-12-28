import QOU.Transcendental.MathlibExt.PlaneCoordinates.MatEntryAdd

/-!
# Operators on the plane in coordinates, step 6 of 12: `matEntry_smul`

The overview is in `QOU.Transcendental.MathlibExt.PlaneCoordinates`.

Archimedean step: T3 `MathlibExt.GeneralLinear.matEntry_smul`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms

/-- The entries of a real multiple. -/
theorem matEntry_smul (r : ℝ) (a : Plane) (i j : Fin 2) : matEntry (r • a) i j = r * matEntry a i j := by
  change (algebraMap ℝ ℂ r • op a (EuclideanSpace.single j 1)) i = _
  rfl

end MathlibExt.GeneralLinear
