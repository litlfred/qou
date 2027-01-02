import QOU.Transcendental.MathlibExt.IdealLimit.RankOneSmul

/-!
# The volume integral when the vertices go to the boundary, step 6 of 21: `coe_actPt`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.coe_actPt`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The point of the cone given by `b b*`. -/
noncomputable def sqPt (b : Planeˣ) : cone Plane := actPt b ⟨1, one_mem_squares⟩

/-- The action of a unit on a point of the cone. -/
theorem coe_actPt (g : Planeˣ) (x : cone Plane) : ((actPt g x : Herm Plane) : Plane) = g * (x : Herm Plane) * star (g : Plane) :=
  coe_sandwich (g : Plane) (x : Herm Plane)

end MathlibExt.GeneralLinear
