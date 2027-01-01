import QOU.Transcendental.MathlibExt.IdealLimit.HermCoordsSqPt

/-!
# The volume integral when the vertices go to the boundary, step 8 of 21: `convex_plane`

The overview is in `QOU.Transcendental.MathlibExt.IdealLimit`.

Archimedean step: T3 `MathlibExt.GeneralLinear.convex_plane`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

/-- The positive definite `2 × 2` matrices form a convex set. -/
theorem convex_plane : Convex ℝ (squares Plane) := convex_squares_of_starConvex (starConvex_squares ℂ (Fin 2))

end MathlibExt.GeneralLinear
