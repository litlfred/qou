import QOU.Transcendental.MathlibExt.IdealLimit.TetraIntegralCycle

/-!
# The volume integral when the vertices go to the boundary, step 15 of 21: `tetraIntegral_cycle_swap`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.tetraIntegral_cycle_swap`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- Exchanging the second and the last vertex changes the sign. -/
theorem tetraIntegral_cycle_swap (a b c e : cone Plane) : tetraIntegral (hermCoords a) (hermCoords e) (hermCoords c) (hermCoords b) = -tetraIntegral (hermCoords a) (hermCoords b) (hermCoords c) (hermCoords e) := by
  have h₁ := tetraIntegral_swap a e b c
  have h₂ := tetraIntegral_cycle a e b c
  linarith

end MathlibExt.GeneralLinear
